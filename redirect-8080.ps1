$port = 8080
$target = "http://192.168.1.183:8081/"
$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Any, $port)
$listener.Start()

while ($true) {
  $client = $listener.AcceptTcpClient()
  try {
    $stream = $client.GetStream()
    $reader = [System.IO.StreamReader]::new($stream)
    $requestLine = $reader.ReadLine()
    $path = "/"

    if (-not [string]::IsNullOrWhiteSpace($requestLine)) {
      $parts = $requestLine.Split(" ")
      if ($parts.Length -gt 1) { $path = $parts[1] }
    }

    while ($reader.Peek() -gt -1) {
      $line = $reader.ReadLine()
      if ([string]::IsNullOrEmpty($line)) { break }
    }

    $location = $target.TrimEnd("/") + $path
    $body = [System.Text.Encoding]::UTF8.GetBytes("Redirecionando para $location")
    $header = "HTTP/1.1 302 Found`r`nLocation: $location`r`nContent-Type: text/plain; charset=utf-8`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
    $headerBytes = [System.Text.Encoding]::ASCII.GetBytes($header)
    $stream.Write($headerBytes, 0, $headerBytes.Length)
    $stream.Write($body, 0, $body.Length)
  }
  finally {
    $client.Close()
  }
}
