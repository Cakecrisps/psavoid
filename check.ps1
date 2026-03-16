$base64String = "JABjAD0AbgBlAHcALQBvAGIAagBlAGMAdAAgAG4AZQB0AC4AdwBlAGIAYwBsAGkAZQBuAHQAOwBJAEUAWAAoAFsAVABlAHgAdAAuAEUAbgBjAG8AZABpAG4AZwBdADoAOgBVAG4AaQBjAG8AZABlAC4ARwBlAHQAUwB0AHIAaQBuAGcAKABbAEMAbwBuAHYAZQByAHQAXQA6ADoARgByAG8AbQBCAGEAcwBlADYANABTAHQAcgBpAG4AZwAoACQAYwAuAGQAbwB3AG4AbABvAGEAZABzAHQAcgBpAG4AZwAoACcAaAB0AHQAcAA6AC8ALwA4ADIALgAxADEANQAuADcALgAxADQANAA6ADUANQA1ADUALwBwACcAKQApACkAKQA="

# Важно: используем Unicode (UTF-16LE), так как в Base64 закодирован PS-код
$decodedBytes = [System.Convert]::FromBase64String($base64String)
$decodedText = [System.Text.Encoding]::Unicode.GetString($decodedBytes)

Write-Host "--- DECODED CODE START ---" -ForegroundColor Cyan
$decodedText
Write-Host "--- DECODED CODE END ---" -ForegroundColor Cyan
