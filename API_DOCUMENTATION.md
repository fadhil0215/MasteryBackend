# 📚 MK3-Mastery API Documentation

## Overview
MK3-Mastery adalah REST API untuk sistem manajemen toko online yang dibangun dengan Laravel. API ini menyediakan fitur authentication, manajemen kategori produk, dan manajemen produk.

**Base URL:** `http://127.0.0.1:8000/api`

---

## 🔐 Authentication

API menggunakan **Sanctum Token Authentication**. Beberapa endpoint memerlukan token yang diperoleh dari login.

### Cara Mendapatkan Token:
1. Register user baru atau login dengan email & password
2. Salin `access_token` dari response
3. Gunakan token di header: `Authorization: Bearer {token}`

---

## ✅ API Endpoints

### 🔓 PUBLIC ENDPOINTS (Tidak perlu auth)

#### 1. GET - List All Categories
```http
GET /api/categories
```

**Response (200 OK):**
```json
{
  "status": true,
  "message": "List Kategori",
  "data": [
    {
      "id": 1,
      "name": "Elektronik",
      "created_at": "2026-03-31T06:47:56.000000Z",
      "updated_at": "2026-03-31T06:47:56.000000Z"
    }
  ]
}
```

---

#### 2. GET - Get Category by ID
```http
GET /api/categories/{id}
```

**Response (200 OK):**
```json
{
  "data": {
    "id": 1,
    "name": "Elektronik",
    "created_at": "2026-03-31T06:47:56.000000Z",
    "updated_at": "2026-03-31T06:47:56.000000Z"
  }
}
```

**Response (404 Not Found):**
```json
{
  "message": "Tidak ditemukan"
}
```

---

#### 3. GET - List All Products
```http
GET /api/products
GET /api/products?page=1
GET /api/products?name=laptop
```

**Query Parameters:**
- `page` (integer) - Page number (default: 1)
- `name` (string) - Search product by name

**Response (200 OK):**
```json
{
  "current_page": 1,
  "data": [
    {
      "id": 1,
      "category_id": 1,
      "name": "Laptop HP Pavilion",
      "description": "Laptop gaming berkualitas",
      "price": 8500000,
      "stock": 5,
      "image": null,
      "created_at": "2026-03-31T06:48:12.000000Z",
      "updated_at": "2026-03-31T06:48:12.000000Z",
      "category": {
        "id": 1,
        "name": "Elektronik"
      }
    }
  ],
  "total": 1,
  "per_page": 5,
  "last_page": 1
}
```

---

#### 4. GET - Get Product by ID
```http
GET /api/products/{id}
```

**Response (200 OK):**
```json
{
  "data": {
    "id": 1,
    "category_id": 1,
    "name": "Laptop HP Pavilion",
    "description": "Laptop gaming berkualitas",
    "price": 8500000,
    "stock": 5,
    "image": null,
    "created_at": "2026-03-31T06:48:12.000000Z",
    "updated_at": "2026-03-31T06:48:12.000000Z",
    "category": {
      "id": 1,
      "name": "Elektronik"
    }
  }
}
```

---

### 🔓 AUTH ENDPOINTS (Umum)

#### 5. POST - Register New User
```http
POST /api/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

**Validasi:**
- `name` - Required
- `email` - Required, Email format, Unique
- `password` - Required, Minimum 8 characters

**Response (201 Created):**
```json
{
  "message": "Register Berhasil",
  "data": {
    "name": "John Doe",
    "email": "john@example.com",
    "updated_at": "2026-03-31T06:45:00.000000Z",
    "created_at": "2026-03-31T06:45:00.000000Z",
    "id": 2
  }
}
```

**Response (422 Unprocessable Entity):**
```json
{
  "email": ["Email sudah terdaftar"]
}
```

---

#### 6. POST - Login User
```http
POST /api/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "message": "Login Berhasil",
  "access_token": "1|7vGmL6CB5LEkUVPtrRrt3M19nZ8tLELz7cBQAeyp25a66034",
  "token_type": "Bearer"
}
```

**Response (401 Unauthorized):**
```json
{
  "message": "Email atau Password salah"
}
```

---

#### 7. POST - Logout User
```http
POST /api/logout
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "message": "Logout Berhasil"
}
```

---

### 🔐 PROTECTED ENDPOINTS (Memerlukan auth)

> ⚠️ Semua endpoint di bawah memerlukan header:
> ```
> Authorization: Bearer {access_token}
> ```

---

#### 8. POST - Create Category
```http
POST /api/categories
Authorization: Bearer {token}
Content-Type: application/json

{
  "name": "Elektronik"
}
```

**Validasi:**
- `name` - Required, Unique

**Response (201 Created):**
```json
{
  "status": true,
  "message": "Kategori dibuat",
  "data": {
    "name": "Elektronik",
    "updated_at": "2026-03-31T06:47:56.000000Z",
    "created_at": "2026-03-31T06:47:56.000000Z",
    "id": 1
  }
}
```

**Response (422 Unprocessable Entity):**
```json
{
  "errors": {
    "name": ["Nama kategori sudah ada"]
  }
}
```

---

#### 9. PUT - Update Category
```http
PUT /api/categories/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
  "name": "Elektronik Updated"
}
```

**Response (200 OK):**
```json
{
  "message": "Berhasil update",
  "data": {
    "id": 1,
    "name": "Elektronik Updated",
    "created_at": "2026-03-31T06:47:56.000000Z",
    "updated_at": "2026-03-31T06:48:00.000000Z"
  }
}
```

---

#### 10. DELETE - Delete Category
```http
DELETE /api/categories/{id}
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "message": "Berhasil dihapus"
}
```

---

#### 11. POST - Create Product
```http
POST /api/products
Authorization: Bearer {token}
Content-Type: application/json

{
  "category_id": 1,
  "name": "Laptop HP",
  "description": "Laptop gaming dengan spesifikasi tinggi",
  "price": 8500000,
  "stock": 10
}
```

**Validasi:**
- `category_id` - Required, Must exist in categories table
- `name` - Required
- `price` - Required, Numeric
- `stock` - Required, Numeric
- `description` - Optional
- `image` - Optional, Image file (JPEG, PNG, JPG), Max 2MB

**Response (201 Created):**
```json
{
  "message": "Produk tersimpan",
  "data": {
    "category_id": 1,
    "name": "Laptop HP",
    "price": 8500000,
    "stock": 10,
    "description": "Laptop gaming dengan spesifikasi tinggi",
    "image": null,
    "updated_at": "2026-03-31T06:48:12.000000Z",
    "created_at": "2026-03-31T06:48:12.000000Z",
    "id": 1
  }
}
```

---

#### 12. PUT - Update Product
```http
PUT /api/products/{id}
Authorization: Bearer {token}
Content-Type: application/json

{
  "name": "Laptop HP Updated",
  "price": 9000000,
  "stock": 15
}
```

**Validasi (Optional Fields):**
- `category_id` - Numeric, Must exist in categories
- `price` - Numeric
- `stock` - Numeric
- `image` - Image file

**Response (200 OK):**
```json
{
  "message": "Berhasil update",
  "data": {
    "id": 1,
    "category_id": 1,
    "name": "Laptop HP Updated",
    "price": 9000000,
    "stock": 15,
    "description": "Laptop gaming dengan spesifikasi tinggi",
    "image": null,
    "created_at": "2026-03-31T06:48:12.000000Z",
    "updated_at": "2026-03-31T06:48:25.000000Z"
  }
}
```

---

#### 13. DELETE - Delete Product
```http
DELETE /api/products/{id}
Authorization: Bearer {token}
```

**Response (200 OK):**
```json
{
  "message": "Berhasil dihapus"
}
```

---

## 📊 Status Code Reference

| Code | Meaning | Usage |
|------|---------|-------|
| 200 | OK | Request successful |
| 201 | Created | Resource created successfully |
| 401 | Unauthorized | Missing or invalid token |
| 404 | Not Found | Resource not found |
| 422 | Unprocessable Entity | Validation error |
| 500 | Internal Server Error | Server error |

---

## 🧪 Testing dengan REST Client

File `api.http` sudah disediakan untuk testing. Ikuti langkah berikut:

1. **Install VS Code Extension:** "REST Client" by Huachao Mao
2. **Buka file:** `api.http`
3. **Update token variable:** Sesuaikan `@token` dengan token dari login
4. **Klik "Send Request"** pada setiap endpoint untuk test

---

## 📝 Notes

- Semua timestamp menggunakan format ISO 8601
- Password di-hash menggunakan BCRYPT
- Token berlaku selama sesi aktif
- Pagination default 5 Items per page untuk Products
- Search products case-insensitive (LIKE query)

---

## 🚀 Quick Start

### 1. Register & Login
```bash
# Register
POST /api/register
{
  "name": "Your Name",
  "email": "your@email.com",
  "password": "password123"
}

# Login dan copy token
POST /api/login
{
  "email": "your@email.com",
  "password": "password123"
}
```

### 2. Create Category
```bash
POST /api/categories
Authorization: Bearer {token}
{
  "name": "Kategori Anda"
}
```

### 3. Create Product
```bash
POST /api/products
Authorization: Bearer {token}
{
  "category_id": 1,
  "name": "Produk Anda",
  "price": 100000,
  "stock": 10,
  "description": "Deskripsi"
}
```

---

Generated: March 31, 2026
