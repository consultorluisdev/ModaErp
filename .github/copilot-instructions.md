# Copilot Instructions for ModaErp

## Architecture Overview

ModaErp is a full-stack ERP system with:
- **Backend**: .NET 8 API (SQLite, EF Core) with Controllers → DTOs → Models pattern
- **Frontend**: Flutter app using Dio HTTP client for API communication

### Key Data Flows
- **Authentication**: RegisterDto/LoginDto → Usuario model (BCrypt password hashing)
- **Sales Domain**: VendaDTO validates Cliente exists, checks credit limits (Crediario), creates VendaItem entries
- **Product Management**: ProdutoDTO maps to Produto (with Estoque tracking)

## Backend Development (C#)

### Project Structure & Patterns
- Controllers: Located in `/Controllers/`, follow RESTful conventions with `[ApiController]` + `[Route("api/...")]`
- DTOs: Use C# records for input validation (e.g., `record LoginDto([Required] string Email, ...)`), stored in `/DTOs/`
- Models: Domain entities in `/Model/` - include navigation properties for relationships (e.g., `Cliente Cliente { get; set; }`)
- DbContext: Single `AppDbContext` in `/Data/` manages all DbSets; dependency-injected via constructor
- Migrations: Auto-applied on startup via `db.Database.Migrate()` in `Program.cs`

### Building & Running
- Build: `dotnet build backend/ModaErp.Api/ModaErp.Api.csproj`
- Watch mode (auto-reload): `dotnet watch run --project backend/ModaErp.Api/ModaErp.Api.csproj`
- Swagger UI available at `/swagger` when running
- Database: SQLite (`modaerp.db`), auto-migrated on first run

### Critical Patterns
1. **Business Logic Location**: VendasController shows proper pattern - validate foreign keys, enforce business rules (credit limits), compute derived fields (total), then persist
2. **Password Security**: Use BCrypt.Net for hashing (already imported); plaintext comparison violates security
3. **Entity Relationships**: Use navigation properties (e.g., `Venda.Cliente`) for EF Core to handle joins
4. **CORS**: Configured to "AllowAll" - tighten before production

## Frontend Development (Flutter)

### Project Structure
- Routes: Centralized in `core/routes.dart` (constants like `Routes.dashboard`)
- Modules: Feature-based organization (`auth/`, `dashboard/`, `home/`)
- Services: API calls via Dio (configured but not yet implemented in Services/)
- Theme: Centralized theming in `theme/`

### API Communication
- Dependency: `dio: ^5.4.0`; `http: ^1.1.0`
- Pattern: Create Dio instance in services, parse API responses to models
- Authentication: Use `flutter_secure_storage` for JWT tokens
- Example expected: `final dio = Dio(BaseOptions(baseUrl: 'http://localhost:5000/api'));`

### Navigation & State
- Routing: Use `Navigator.pushNamed(context, Routes.routeName)` with predefined routes
- State: Provider pattern imported (`provider: ^6.0.5`)
- Local Persistence: `shared_preferences` for non-sensitive app state

## Development Workflows

### When Adding a Feature (e.g., new entity)
1. Backend: Model → Migration → DbSet → DTO → Controller
2. Frontend: Service (Dio) → ViewModel/Provider → Page/Widget
3. Test via Swagger UI before frontend integration

### When Modifying Models
1. Update model in `/Model/`
2. Run migration: `dotnet ef migrations add MigrationName --project backend/ModaErp.Api/`
3. Migration auto-runs on app startup

### Common Issues
- **CORS errors**: Check frontend URL in backend CORS policy
- **Null reference in EF**: Ensure navigation properties are initialized (e.g., `= null!`)
- **DTO mismatch**: Keep DTO fields exactly matching API response/request expectations

## Key Files Reference
- Backend entry: [Program.cs](../backend/ModaErp.Api/Program.cs) (dependency config, migrations trigger)
- Data access: [AppDbContext.cs](../backend/ModaErp.Api/Data/AppDbContext.cs) (all DbSets)
- Auth example: [AuthController.cs](../backend/ModaErp.Api/Controllers/AuthController.cs) (password handling, DTO validation)
- Sales logic: [VendasController.cs](../backend/ModaErp.Api/Controllers/VendasController.cs) (business rules exemplar)
- Frontend entry: [main.dart](../frontend/moda_erp/lib/main.dart) (routing setup)
