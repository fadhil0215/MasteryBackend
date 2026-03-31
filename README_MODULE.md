MODUL: Mastery Backend Laravel API (Untuk Thunder Client)

Instruksi singkat untuk menjalankan dan menguji API dengan Thunder Client:

- Setup:
  1. Pastikan environment `.env` sudah terkonfigurasi (DB, APP_URL).
  2. Jalankan migrate:

```bash
php artisan migrate
php artisan storage:link
```

- Endpoint penting:
  - POST /api/register    -> register (name, email, password)
  - POST /api/login       -> login (email, password) -> dapatkan `access_token`
  - POST /api/logout      -> logout (Authorization: Bearer <token>)
  - GET  /api/categories  -> list kategori
  - POST /api/categories  -> buat kategori (name) [protected]
  - GET  /api/products    -> list produk (query: name, pagination)
  - POST /api/products    -> buat produk (category_id, name, price, stock, description, image) [protected]

- Menggunakan Thunder Client:
  1. Buat environment `local` dengan `base_url` misal: `http://127.0.0.1:8000`.
  2. Register user via `POST {{base_url}}/api/register`.
  3. Login via `POST {{base_url}}/api/login` → salin `access_token`.
  4. Pada setiap request protected, header `Authorization: Bearer <access_token>`.
  5. Untuk upload `image` gunakan form-data pada Thunder Client (key: `image`, type: file).

Jika perlu, saya bisa buatkan koleksi Thunder Client (.json) untuk impor otomatis.
