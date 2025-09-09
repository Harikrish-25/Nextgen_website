@echo off
echo Starting NextGen SafeFood Application...

echo Starting Backend Server...
cd Nextgen-backend
pip install -r requirements.txt
start "Backend" cmd /k "python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload"

timeout /t 3 /nobreak

echo Starting Frontend Development Server...
cd ..\Nextgen-frontend
npm install
start "Frontend" cmd /k "npm run dev"

echo.
echo Backend running on http://localhost:8000
echo Frontend running on http://localhost:5173
echo API Documentation available at http://localhost:8000/api/docs
echo.
echo Press any key to continue...
pause
