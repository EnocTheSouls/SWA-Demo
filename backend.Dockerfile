FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY SistemaAlmacen.Api/*.csproj SistemaAlmacen.Api/
RUN dotnet restore SistemaAlmacen.Api/SistemaAlmacen.Api.csproj
COPY SistemaAlmacen.Api/ SistemaAlmacen.Api/
RUN dotnet publish SistemaAlmacen.Api/SistemaAlmacen.Api.csproj -c Release -o /app

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app .
EXPOSE 5042
ENTRYPOINT ["dotnet", "SistemaAlmacen.Api.dll"]