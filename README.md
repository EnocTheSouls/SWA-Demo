# SWA Demo (portafolio)

Sistema web de gestión de almacén (demo pública) con **datos ficticios**.
No contiene información de ninguna empresa.

## Stack
- Backend: .NET 10 (ASP.NET Core, SignalR, JWT, MySqlConnector)
- Frontend: React 19 + TypeScript + Vite
- BD: MySQL 8

## Demo
- Usuario: `demo`
- Contraseña: `demo123`

## Encender demo (Windows, local sin Docker)
- Doble clic en `encender-demo.bat` (backend 5042 + frontend 5173, BD almacen_db_demo).
- Apagar: `apagar-demo.bat`.
- Usuario: demo / demo123.

## Correr con Docker (recomendado)
```
docker compose up --build
```
- Frontend: http://localhost:8080
- API: http://localhost:5042
- MySQL: localhost:3307

## Correr local
1. Levanta MySQL y aplica `sql/almacen_db_v1.sql`, `_v2.sql`, `_v3.sql`, `seed/seed_demo.sql`.
2. Backend:
   ```
   cd backend/SistemaAlmacen.Api
   dotnet run
   ```
3. Frontend:
   ```
   cd frontend
   npm install
   npm run dev
   ```

## Estructura
- `backend/` API .NET
- `frontend/` SPA React
- `sql/` esquema versionado
- `seed/` datos ficticios de demo
- `docker-compose.yml` orquestación

## Notas
- Datos 100% ficticios.
- Documentación de arquitectura en `../SWA/Documentacion de Analisis/` (referencia).
- Demo pensada para portafolio y entrevistas.