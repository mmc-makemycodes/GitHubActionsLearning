
# Stage 1: Build the application
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

# Copy project file
COPY ["GitHubActionsLearning.csproj", "./"]

# Restore NuGet packages
RUN dotnet restore "GitHubActionsLearning.csproj"

# Copy remaining source code
COPY . .

# Publish application
RUN dotnet publish "GitHubActionsLearning.csproj" \
    -c Release \
    -o /app/publish \
    /p:UseAppHost=false


# Stage 2: Create runtime image
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final

WORKDIR /app

# Copy published application
COPY --from=build /app/publish .

# Configure application port
ENV ASPNETCORE_HTTP_PORTS=8080

EXPOSE 8080

# Start application
ENTRYPOINT ["dotnet", "GitHubActionsLearning.dll"]
