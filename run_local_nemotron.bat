@echo off
echo ========================================================
echo  Starting Local Nemotron LLM Server on RTX 4050 GPU (Port 8082)
echo ========================================================
set "LLAMA_BIN=%LOCALAPPDATA%\Microsoft\WinGet\Packages\ggml.llamacpp_Microsoft.Winget.Source_8wekyb3d8bbwe\llama-server.exe"
if not exist "%LLAMA_BIN%" set "LLAMA_BIN=llama-server.exe"

"%LLAMA_BIN%" -m "%USERPROFILE%\.cache\huggingface\hub\models--nvidia--NVIDIA-Nemotron-3-Nano-4B-GGUF\blobs\be5d9a656a51922f24f1f09a759cebb694e1f5d9728bf0ef9f8c972c5a0b5ef2" --port 8082 --host 127.0.0.1 --device Vulkan0 -ngl 99 --ctx-size 4096
pause
