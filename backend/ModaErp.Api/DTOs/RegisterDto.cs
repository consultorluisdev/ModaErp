using System.Text.Json;
using System.Text.Json.Serialization;

namespace ModaErp.Api.DTOs;

public record RegisterDto(
    [property: JsonPropertyName("email")] string Email,
    [property: JsonPropertyName("password")] string Password
);