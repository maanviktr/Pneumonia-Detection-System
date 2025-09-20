@echo off
REM Pneumonia Detection Installation Script for Windows

echo 🏥 Pneumonia Detection Setup
echo ==============================

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python is not installed. Please install Python 3.7+ first.
    pause
    exit /b 1
)

echo ✅ Python found
python --version

REM Check if pip is installed
pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ pip is not installed. Please install pip first.
    pause
    exit /b 1
)

echo ✅ pip found

REM Create virtual environment (optional)
set /p create_venv="Do you want to create a virtual environment? (y/n): "
if /i "%create_venv%"=="y" (
    echo Creating virtual environment...
    python -m venv venv
    call venv\Scripts\activate.bat
    echo ✅ Virtual environment created and activated
)

REM Install requirements
echo Installing required packages...
pip install -r requirements.txt

if %errorlevel% equ 0 (
    echo ✅ All packages installed successfully
) else (
    echo ❌ Failed to install some packages
    pause
    exit /b 1
)

REM Check setup
echo Checking setup...
python -c "import pneumonia_detection.cli; pneumonia_detection.cli.check_setup()"

echo.
echo 🎉 Setup completed successfully!
echo.
echo Next steps:
echo 1. Download a chest X-ray dataset to the 'data/' directory
echo 2. Update image paths in the Jupyter notebook
echo 3. Run: jupyter notebook
echo 4. Open scikit_image_segmentation.ipynb
echo.
echo For more information, see README.md
pause
