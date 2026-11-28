
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS base
WORKDIR /app
EXPOSE 8080
ENV ASPNETCORE_HTTP_PORTS=8080


FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src


COPY ["OmniReserve.Api/OmniReserve.Api.csproj", "OmniReserve.Api/"]
COPY ["OmniReserve.Application/OmniReserve.Application.csproj", "OmniReserve.Application/"]
COPY ["OmniReserve.Domain/OmniReserve.Domain.csproj", "OmniReserve.Domain/"]
COPY ["OmniReserve.Infrastructure/OmniReserve.Infrastructure.csproj", "OmniReserve.Infrastructure/"]


RUN dotnet restore "OmniReserve.Api/OmniReserve.Api.csproj"


COPY . .


WORKDIR "/src/OmniReserve.Api"
RUN dotnet build "OmniReserve.Api.csproj" -c Release -o /app/build


FROM build AS publish
RUN dotnet publish "OmniReserve.Api.csproj" -c Release -o /app/publish


FROM base AS final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "OmniReserve.Api.dll"]