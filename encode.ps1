$csharpCode = Get-Content "Core.cs" -Raw
$ms = New-Object System.IO.MemoryStream
$cs = New-Object System.IO.Compression.GZipStream($ms, [System.IO.Compression.CompressionMode]::Compress)
$sw = New-Object System.IO.StreamWriter($cs)
$sw.Write($csharpCode)
$sw.Flush() 
$sw.Dispose()
$cs.Dispose()

$compressed = [Convert]::ToBase64String($ms.ToArray())
Write-Host "COPY"
Write-Host $compressed
