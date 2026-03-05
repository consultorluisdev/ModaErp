namespace ModaErp.Api.DTOs;

public record VendaItemDTO(int ProdutoId, int Quantidade);

public record VendaDTO(
  int ClienteId,
  bool Crediario,
  List<VendaItemDTO> Itens
);