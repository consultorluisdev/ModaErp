using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Options;
using ModaErp.Api.Data;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

// Add DbContext
builder.Services.AddDbContext<AppDbContext>(opt =>
    opt.UseSqlite("Data Source=modaerp.db"));


// Cors 
builder.Services.AddCors(options =>
{
    options.AddPolicy("Allowall", policy =>
    {
        policy.AllowAnyOrigin()
            .AllowAnyHeader()
            .AllowAnyMethod();
    });
});

var app = builder.Build();

app.UseSwagger();
app.UseSwaggerUI();

// app.UseHttpsRedirection();

app.UseCors("AllowAll");

app.UseAuthentication();

app.MapControllers();

using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<AppDbContext>();
    db.Database.EnsureCreated();
    
    if (!db.Usuarios.Any())
    {
        db.Usuarios.AddRange(
            new ModaErp.Api.Models.Usuario { Email = "admin@modaerp.com", Password = "admin123" },
            new ModaErp.Api.Models.Usuario { Email = "vendedor@modaerp.com", Password = "venda123" }
        );
    }
    
    if (!db.Produtos.Any())
    {
        db.Produtos.AddRange(
            new ModaErp.Api.Models.Produto { Nome = "Camiseta Básica", Preco = 29.90m, Estoque = 100, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Calça Jeans", Preco = 89.90m, Estoque = 50, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Jaqueta de Couro", Preco = 199.90m, Estoque = 20, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Tênis Esportivo", Preco = 149.90m, Estoque = 75, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Bolsa Feminina", Preco = 79.90m, Estoque = 40, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Camisa Social", Preco = 59.90m, Estoque = 60, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Vestido", Preco = 99.90m, Estoque = 30, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Saia", Preco = 49.90m, Estoque = 45, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Blazer", Preco = 129.90m, Estoque = 25, Ativo = true },
            new ModaErp.Api.Models.Produto { Nome = "Shorts", Preco = 39.90m, Estoque = 80, Ativo = true }
        );
    }
    
    if (!db.Clientes.Any())
    {
        db.Clientes.AddRange(
            new ModaErp.Api.Models.Cliente { Nome = "João Silva", Telefone = "(11) 99999-1111", LimiteCredito = 5000m },
            new ModaErp.Api.Models.Cliente { Nome = "Maria Santos", Telefone = "(11) 99999-2222", LimiteCredito = 3000m },
            new ModaErp.Api.Models.Cliente { Nome = "Pedro Oliveira", Telefone = "(11) 99999-3333", LimiteCredito = 2000m },
            new ModaErp.Api.Models.Cliente { Nome = "Ana Costa", Telefone = "(11) 99999-4444", LimiteCredito = 4000m },
            new ModaErp.Api.Models.Cliente { Nome = "Carlos Souza", Telefone = "(11) 99999-5555", LimiteCredito = 1500m }
        );
    }
    
    db.SaveChanges();
}

app.Run("http://0.0.0.0:5161");
