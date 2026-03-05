using Microsoft.EntityFrameworkCore;
using ModaErp.Api.Models;

namespace ModaErp.Api.Data;

public class AppDbContext : DbContext
{
  public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

  public DbSet<Produto> Produtos => Set<Produto>();
  public DbSet<Cliente> Clientes => Set<Cliente>();
  public DbSet<Venda> Vendas => Set<Venda>();
  public DbSet<VendaItem> VendaItens => Set<VendaItem>();
  public DbSet<Usuario> Usuarios => Set<Usuario>();
}
