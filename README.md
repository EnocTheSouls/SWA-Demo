# SWA — Sistema Web de Almacén

> **DEMO PÚBLICA — versión de demostración del sistema real.**
> Esta app es una **demostración** de un sistema mayor que opera en una planta real.
> El sistema original es **privado** (propiedad de la empresa) y no se distribuye.
> Aquí se muestran las mismas pantallas y flujos con **datos ficticios**, sin
> información de ninguna empresa. Úselo solo con fines de portafolio y evaluación.

SWA es un **sistema maestro de almacén** que reemplaza el trabajo manual en
Excel/papel por una fuente única de verdad, con trazabilidad por serial/kit y
control por roles. Integra la cadena completa: **PICS → MRP → Plan Diario →
Surtido → 5MF → Inventario**.

---

## Qué resuelve

- Fin del “todo mundo corriendo”: existencias y prioridades visibles para todos.
- Escaneo real de kits con validación contra PICS (solo se surte lo recibido).
- Importación diaria de PICS/MRP que **acumula** y conserva estados ya escaneados.
- Plan diario por proyecto/familia/arnés con avance y semáforos.
- Trazabilidad de consumos, posposiciones y cierres por turno.
- Acceso móvil (responsive) para piso de producción.

## Funciones principales

- **PICS**: importación diaria de kits (upsert por serial, no pisa lo escaneado).
- **MRP**: importación semanal de requerimientos y vigencia por periodo.
- **Plan Diario**: materiales por fecha/proyecto/familia/arnés, avance y escaneo.
- **Surtido**: secuencia bloqueada, escaneo de serial, descuento y estados.
- **5MF / Cambios de diseño**: control de versiones y comparativos.
- **Inventario**: existencias, movimientos y alertas.
- **Seguridad**: JWT por rol (ADMINISTRADOR, SUPERVISOR, MATERIALISTA, etc.).
- **UX**: responsive, tablas con scroll, toasts, estados de carga/vacío.

## Stack

- **Backend**: .NET 10 (ASP.NET Core, SignalR, JWT, MySqlConnector)
- **Frontend**: React 19 + TypeScript + Vite
- **Base de datos**: MySQL 8

## Demo

- Usuario: `demo`
- Contraseña: `demo123`

### Encender la demo (Windows, local sin Docker)
- Doble clic en `encender-demo.bat` (backend 5042 + frontend 5173, BD `almacen_db_demo`).
- Apagar: `apagar-demo.bat`.

### Con Docker (recomendado)
```
docker compose up --build
```
- Frontend: http://localhost:8080
- API: http://localhost:5042
- MySQL: localhost:3307

### Local (sin Docker)
1. Levanta MySQL y aplica `sql/almacen_db_v1.sql`, `_v2.sql`, `_v3.sql`, `seed/seed_demo.sql`.
2. Backend: `cd backend/SistemaAlmacen.Api` → `dotnet run`.
3. Frontend: `cd frontend` → `npm install` → `npm run dev`.

## Capturas

> Pendiente de agregar imágenes de la demo (login, plan diario, escaneo, inventario).

## Nota

Este repositorio es la **demo pública** de un sistema que en producción es
**privado**. Si necesita ver el alcance real o una demostración guiada, puede
solicitarla; el código del sistema real no se comparte por ser propiedad de la
empresa.