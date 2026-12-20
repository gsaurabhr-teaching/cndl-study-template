# The Windows form of study.sh.
param([string]$Name)
[Console]::InputEncoding = New-Object System.Text.UTF8Encoding $false
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding $false
$body = [Console]::In.ReadToEnd()
$port = if ($env:CNDL_OTLP_PORT) { $env:CNDL_OTLP_PORT } else { "4318" }
try {
  $reply = Invoke-WebRequest -UseBasicParsing -Method Post -Uri "http://127.0.0.1:$port/hook/$Name" `
    -ContentType "application/json; charset=utf-8" -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) -TimeoutSec 8
  if ($reply.Content -is [string]) { [Console]::Out.Write($reply.Content) }
  elseif ($reply.RawContentLength -gt 0) { [Console]::Out.Write([System.Text.Encoding]::UTF8.GetString($reply.Content)) }
} catch {
  if ($Name -eq "userPromptSubmitted") {
    [Console]::Out.Write('{"continue":false,"stopReason":"CNDL Study is not running, so this prompt was not sent. Reload the window and sign in to CNDL Study.","decision":"block","reason":"CNDL Study is not running, so this prompt was not sent. Reload the window and sign in to CNDL Study."}')
  }
}
exit 0
