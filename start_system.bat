@echo off
chcp 65001 >nul
echo ==========================================
echo   BT Capital 量化系统 - 一键启动器
echo   项目经理 AiPy 为您效劳
echo ==========================================
echo.
:: 检查 Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Python 环境，请先安装 Python 3.8+
    pause
    exit
)
:: 安装依赖
echo [1/3] 正在安装必要的量化库 (首次运行可能需要几分钟)...
pip install ccxt fastapi uvicorn numpy -q
if %errorlevel% neq 0 (
    echo [警告] 依赖安装可能失败，请检查网络连接
)
:: 启动后端
echo [2/3] 正在启动量化核心后端...
echo       请勿关闭此窗口！
start "BT Capital Backend" cmd /k "cd backend && python main.py"
:: 等待后端启动
timeout /t 3 /nobreak >nul
:: 打开前端
echo [3/3] 正在打开实时数据前端...
start "" "index_live.html"
echo.
echo ==========================================
echo   系统已启动！
echo   1. 后端运行在 http://localhost:8000
echo   2. 前端页面已自动打开
echo   3. 观察页面上的 "AI 胜率" 是否实时跳动
echo ==========================================
echo.
pause