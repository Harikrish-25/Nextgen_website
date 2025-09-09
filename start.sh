#!/bin/bash

# Start both frontend and backend services

echo "Starting NextGen SafeFood Application..."

# Start backend in background
echo "Starting Backend Server..."
cd Nextgen-backend
python -m pip install -r requirements.txt
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload &
BACKEND_PID=$!

# Wait a moment for backend to start
sleep 3

# Start frontend
echo "Starting Frontend Development Server..."
cd ../Nextgen-frontend
npm install
npm run dev &
FRONTEND_PID=$!

echo "Backend running on http://localhost:8000"
echo "Frontend running on http://localhost:5173"
echo "API Documentation available at http://localhost:8000/api/docs"

# Function to cleanup processes on exit
cleanup() {
    echo "Shutting down services..."
    kill $BACKEND_PID 2>/dev/null
    kill $FRONTEND_PID 2>/dev/null
    exit
}

# Trap cleanup function on script exit
trap cleanup EXIT INT TERM

# Wait for processes
wait
