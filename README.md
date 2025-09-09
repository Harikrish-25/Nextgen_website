# NextGen SafeFood - Full Stack Application

A comprehensive health and wellness e-commerce platform with WhatsApp integration for order notifications and booking confirmations.

## 🚀 Features

- **E-commerce Platform**: Product catalog, shopping cart, and order placement
- **Awareness Programs**: School and community awareness program bookings
- **Training & Consulting**: Corporate training and consulting service requests
- **Contact System**: Direct contact form submissions
- **WhatsApp Integration**: All user interactions are forwarded to admin via WhatsApp
- **Responsive Design**: Mobile-first design with Tailwind CSS
- **Real-time Notifications**: Instant WhatsApp notifications for all activities

## 🏗️ Architecture

### Frontend (React + TypeScript + Vite)
- **Framework**: React 18 with TypeScript
- **Build Tool**: Vite for fast development and building
- **Styling**: Tailwind CSS for responsive design
- **Icons**: Lucide React for consistent iconography
- **Routing**: React Router DOM for navigation

### Backend (FastAPI + Python)
- **Framework**: FastAPI for high-performance API
- **Language**: Python 3.8+
- **Stateless Design**: No database - direct WhatsApp integration
- **Rate Limiting**: SlowAPI for request rate limiting
- **CORS**: Configured for frontend integration
- **Documentation**: Auto-generated API docs with Swagger

## 📁 Project Structure

```
Nextgen-Safefood/
├── Nextgen-frontend/          # React frontend application
│   ├── src/
│   │   ├── components/        # Reusable components
│   │   ├── pages/             # Page components
│   │   ├── services/          # API service layer
│   │   └── assets/            # Static assets
│   ├── package.json
│   └── vite.config.ts
├── Nextgen-backend/           # FastAPI backend application
│   ├── app/
│   │   ├── routers/           # API route handlers
│   │   ├── schemas/           # Pydantic models
│   │   ├── services/          # Business logic
│   │   └── utils/             # Utility functions
│   ├── requirements.txt
│   └── .env.example
├── start.bat                  # Windows startup script
├── start.sh                   # Unix startup script
└── README.md
```

## 🛠️ Setup Instructions

### Prerequisites
- **Node.js** (v16 or higher)
- **Python** (v3.8 or higher)
- **WhatsApp Business API** access (optional for development)

### 1. Clone the Repository
```bash
git clone <repository-url>
cd Nextgen-Safefood
```

### 2. Backend Setup
```bash
cd Nextgen-backend

# Install Python dependencies
pip install -r requirements.txt

# Create environment file
cp .env.example .env

# Edit .env file with your configuration
# WHATSAPP_API_TOKEN=your_token_here
# ADMIN_WHATSAPP_NUMBER=+1234567890
```

### 3. Frontend Setup
```bash
cd ../Nextgen-frontend

# Install Node.js dependencies
npm install

# Create environment file
echo "VITE_API_URL=http://localhost:8000" > .env
```

### 4. Start the Application

#### Option A: Use Startup Scripts (Recommended)

**Windows:**
```bash
# Double-click start.bat or run in Command Prompt
start.bat
```

**Linux/Mac:**
```bash
# Make script executable and run
chmod +x start.sh
./start.sh
```

#### Option B: Manual Start

**Terminal 1 - Backend:**
```bash
cd Nextgen-backend
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

**Terminal 2 - Frontend:**
```bash
cd Nextgen-frontend
npm run dev
```

## 🌐 Application URLs

- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/api/docs
- **Health Check**: http://localhost:8000/api/health

## 📱 WhatsApp Integration Setup

### 1. Get WhatsApp Business API Access
- Sign up for WhatsApp Business API
- Obtain your API token and phone number
- Get admin WhatsApp number for notifications

### 2. Configure Environment Variables
```env
# Backend .env file
WHATSAPP_API_TOKEN=your_api_token_here
WHATSAPP_PHONE_NUMBER=your_business_phone_number
ADMIN_WHATSAPP_NUMBER=admin_phone_number
```

### 3. Message Templates
The system sends formatted WhatsApp messages for:
- **Order Confirmations**: Customer details, products, total amount
- **Awareness Bookings**: School details, contact info, session preferences
- **Training Requests**: Company details, training requirements
- **Contact Inquiries**: Customer messages and contact information

## 🔄 API Endpoints

### Products
- `GET /api/products` - Get all products
- `GET /api/products/{id}` - Get specific product

### Orders
- `POST /api/orders/submit` - Submit new order

### Awareness Programs
- `POST /api/awareness/submit` - Submit awareness program booking

### Training & Consulting
- `POST /api/training/submit` - Submit training request

### Contact
- `POST /api/contact/submit` - Submit contact form

### Utilities
- `GET /api/health` - Health check endpoint

## 🎨 Frontend Features

### Pages
- **Landing Page**: Hero section, featured products, services overview
- **Products Page**: Product catalog with filtering and search
- **Product Details**: Individual product information and reviews
- **Cart Page**: Shopping cart with checkout functionality
- **Awareness Program**: School awareness program booking
- **Training & Consulting**: Corporate service requests
- **Contact Page**: Contact form and company information
- **Profile Page**: User account management (UI only)

### Components
- **Navbar**: Responsive navigation with mobile menu
- **Footer**: Company information and links
- **ScrollToTop**: Automatic scroll to top on page changes

## 🔧 Development

### Frontend Development
```bash
cd Nextgen-frontend
npm run dev          # Start development server
npm run build        # Build for production
npm run preview      # Preview production build
npm run lint         # Run ESLint
```

### Backend Development
```bash
cd Nextgen-backend
python -m uvicorn app.main:app --reload  # Start with hot reload
```

## 📦 Deployment

### Frontend Deployment
1. Build the application: `npm run build`
2. Deploy the `dist` folder to your hosting service
3. Configure environment variables for production API URL

### Backend Deployment
1. Install dependencies: `pip install -r requirements.txt`
2. Configure production environment variables
3. Run with production ASGI server: `uvicorn app.main:app --host 0.0.0.0 --port 8000`

## 🔒 Environment Variables

### Backend (.env)
```env
# WhatsApp Configuration
WHATSAPP_API_TOKEN=your_whatsapp_api_token
WHATSAPP_PHONE_NUMBER=your_whatsapp_phone_number
ADMIN_WHATSAPP_NUMBER=admin_whatsapp_number

# API Configuration
SECRET_KEY=your_secret_key_here
CORS_ORIGINS=http://localhost:3000,http://localhost:5173
LOG_LEVEL=INFO

# Rate Limiting
RATE_LIMIT_REQUESTS=10
RATE_LIMIT_WINDOW=60
```

### Frontend (.env)
```env
VITE_API_URL=http://localhost:8000
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Commit your changes: `git commit -am 'Add feature'`
4. Push to the branch: `git push origin feature-name`
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the API documentation at `/api/docs`

## 🔄 Updates

- **v1.0.0**: Initial release with full WhatsApp integration
- Real-time notifications for all user interactions
- Responsive design across all devices
- Complete e-commerce functionality
