# StyleVault — E-Commerce Website

A full-stack clothing store with **Spring Boot** (API), **React** (storefront), and **Angular** (alternate storefront). Includes 16 dummy products for men's and women's clothing.

## Project structure

```
├── backend/           # Java Spring Boot REST API (port 8080)
├── react-frontend/    # React + Vite storefront (port 5173)
├── angular-frontend/  # Angular storefront (port 4200)
└── README.md
```

## Prerequisites

- **Java 17+** (for backend). Maven is optional — use `mvnw.cmd` in the `backend` folder if `mvn` is not installed.
- **Node.js 18+** and **npm** (for frontends)

## Quick start (easiest)

Double-click or run from PowerShell in the project root:

```powershell
.\start-all.ps1
```

This opens two windows: **backend** (port 8080) and **React site** (port 5173).

Or start them separately:

```powershell
.\start-backend.ps1    # API only
.\start-frontend.ps1   # React site only (start backend first)
```

### Manual start

**1. Start the API (required first)**

```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

No global Maven install needed — `mvnw.cmd` downloads Maven automatically.

If you have Maven installed globally, you can use `mvn spring-boot:run` instead.

API: http://localhost:8080/api/products

### 2. React storefront

```bash
cd react-frontend
npm install
npm run dev
```

Open: http://localhost:5173

### 3. Angular storefront (optional — pick React or Angular)

```bash
cd angular-frontend
npm install
npm start
```

Open: http://localhost:4200

## API endpoints

| Method | URL | Description |
|--------|-----|-------------|
| GET | `/api/products` | All products |
| GET | `/api/products?gender=women` | Women's clothing |
| GET | `/api/products?gender=men` | Men's clothing |
| GET | `/api/products?search=jeans` | Search by name/category |
| GET | `/api/products?featured=true` | Featured items |
| GET | `/api/products/{id}` | Single product |

## Features

- Responsive layout (mobile, tablet, desktop)
- Filter by **All**, **Women's**, or **Men's**
- Search products
- Add to bag / cart drawer
- Featured product badges
- Product images from Unsplash

## Sample products

**Women's:** Floral Midi Dress, High-Waist Jeans, Cashmere Sweater, Linen Blazer, Silk Blouse, Pleated Skirt, Leggings, Wool Trench Coat

**Men's:** Oxford Shirt, Chino Pants, Merino Sweater, Denim Jacket, Performance Polo, Dark Jeans, Puffer Vest, Leather Belt
