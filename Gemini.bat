@echo off
echo Attempting to launch WSL with command: "C:\Program Files\WSL\wsl.exe" -d Ubuntu -- bash -ic "source ~/.nvm/nvm.sh && nvm use default && gemini %* || true; bash"
"C:\Program Files\WSL\wsl.exe" -d Ubuntu -- bash -ic "source ~/.nvm/nvm.sh && nvm use default && gemini %* || true; bash"
if %errorlevel% neq 0 (
    echo.
    echo An error occurred when trying to launch WSL.
    echo Please ensure WSL is installed and "C:\Program Files\WSL\wsl.exe" is the correct path.
    pause
)
exit