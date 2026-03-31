# 📦 MK3-Mastery API - REST API Laravel

Proyek ini adalah implementasi lengkap dari REST API untuk sistem toko online yang dibangun dengan **Laravel 11** untuk kelas SMK/Mastery Backend.

## 🎯 Fitur Utama

✅ **Autentikasi & Otorisasi**
- Register user baru
- Login dengan token Bearer (Laravel Sanctum)
- Logout dan invalidate token
- Password hashing (bcrypt)

✅ **Management Kategori**
- Create, Read, Update, Delete kategori barang
- List semua kategori
- Get kategori by ID

✅ **Management Produk**
- CRUD produk dengan relasi kategori
- Upload foto produk (image storage)
- Search produk by name
- Pagination (5 items per page)
- Stok tracking
- Deskripsi produk

✅ **API Protection**
- Public endpoints untuk GET (read)
- Protected endpoints untuk POST/PUT/DELETE (create/update/delete)
- Token-based authentication
- Input validation & error handling

---

## 🚀 Quick Start

### 1. Install Dependencies
```bash
composer install
php artisan key:generate
```

### 2. Setup Database
```bash
# Edit .env - sesuaikan DB_DATABASE, DB_USERNAME, DB_PASSWORD
cp .env.example .env

# Jalankan migrasi
php artisan migrate:fresh --seed

# Setup storage link
php artisan storage:link
```

### 3. Run Server
```bash
php artisan serve
```
Server akan jalan di `http://127.0.0.1:8000`

### 4. Testing API
Gunakan file `api.http` untuk testing dengan REST Client extension di VS Code.

---

## 📖 Dokumentasi API

Lihat file **`API_DOCUMENTATION.md`** untuk dokumentasi lengkap yang mencakup:
- ✅ Semua API endpoints
- ✅ Request/Response examples
- ✅ Validasi field untuk setiap endpoint
- ✅ HTTP status codes & error handling
- ✅ Authentication flow
- ✅ Quick start examples

---

## 🔌 API Endpoints

### Public Routes (Tanpa Login)
```
GET    /api/categories              - List semua kategori
GET    /api/categories/{id}         - Get detail kategori
GET    /api/products                - List semua produk (paginated)
GET    /api/products/{id}           - Get detail produk
POST   /api/register                - Register user baru
POST   /api/login                   - Login & dapatkan token
```

### Protected Routes (Perlu Token)
```
POST   /api/categories              - Create kategori
PUT    /api/categories/{id}         - Update kategori
DELETE /api/categories/{id}         - Delete kategori

POST   /api/products                - Create produk
PUT    /api/products/{id}           - Update produk
DELETE /api/products/{id}           - Delete produk

POST   /api/logout                  - Logout (invalidate token)
```

---

## 📋 Database Schema

```
Users
├── id
├── name
├── email (unique)
├── password
└── created_at / updated_at

Categories
├── id
├── name (unique)
└── created_at / updated_at

Products
├── id
├── category_id (FK)
├── name
├── description
├── price
├── stock
├── image
└── created_at / updated_at

Personal Access Tokens (Sanctum)
├── id
├── tokenable_type / tokenable_id
├── name
├── token (unique)
├── abilities
└── expires_at
```

---

## 🧪 Testing

### Register & Login
```bash
# Register
POST /api/register
{
  "name": "Admin",
  "email": "admin@example.com",
  "password": "password123"
}

# Login - dapatkan token
POST /api/login
{
  "email": "admin@example.com",
  "password": "password123"
}
```

### Create & List Data
```bash
# Create category (protected)
POST /api/categories
Authorization: Bearer {token}
{
  "name": "Elektronik"
}

# Get data (public)
GET /api/categories
GET /api/products
```

---

## 📚 Struktur Folder

```
app/
├── Http/Controllers/Api/
│   ├── AuthController.php
│   ├── CategoryController.php
│   └── ProductController.php
├── Models/
│   ├── User.php
│   ├── Category.php
│   └── Product.php

database/
├── migrations/
└── seeders/

routes/
├── api.php
└── web.php

storage/
├── app/public/products/
└── logs/
```

---

## 💡 Key Features

| Feature | Status |
|---------|--------|
| Authentication | ✅ Token-based |
| Authorization | ✅ Protected routes |
| CRUD Operations | ✅ Full CRUD |
| Search & Filter | ✅ By name |
| Pagination | ✅ 5 per page |
| Input Validation | ✅ All fields |
| Image Upload | ✅ Products |

---

## 🔒 Security

✅ Password hashing (bcrypt)  
✅ Token authentication (Sanctum)  
✅ Input validation  
✅ SQL injection prevention  
✅ CSRF protection  

---

## 📝 Files

- `api.http` - REST Client testing
- `API_DOCUMENTATION.md` - Full API docs
- `.env.example` - Environment template

---

## ✨ Tech Stack

- Laravel 11.x
- PHP 8.5+
- MySQL 5.7+
- Laravel Sanctum

---

**Created:** March 2026  
**Status:** ✅ Complete & Tested  
**License:** Free for educational purposes
