# ETAPA 1: Construcción (Build)
# Usamos una imagen que tiene todas las herramientas de desarrollo (.NET SDK)
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copiamos el archivo de proyecto y restauramos dependencias
COPY ["MiapiDevOps.csproj", "./"]
RUN dotnet restore "MiapiDevOps.csproj"

# Copiamos todo el resto del código y compilamos
COPY . .
RUN dotnet publish "MiapiDevOps.csproj" -c Release -o /app/publish

# ETAPA 2: Ejecución (Runtime)
# Usamos una imagen mucho más ligera, solo tiene lo necesario para correr la app (sin compiladores)
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app

# Copiamos lo que compilamos en la Etapa 1
COPY --from=build /app/publish .

# Exponemos el puerto 8080 (estándar en contenedores modernos)
EXPOSE 8080

# El comando que arranca la API
ENTRYPOINT ["dotnet", "MiapiDevOps.dll"]