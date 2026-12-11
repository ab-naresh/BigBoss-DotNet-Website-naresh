# BIGBOSS - ASP.NET Core website

A responsive starter business website built with ASP.NET Core Razor Pages and .NET 10.

## Included pages
- Home
- About
- Testimonials
- Register demo form
- Login placeholder
- Health endpoint: `/healthz`

**Important:** Login and registration are UI demonstrations only. No user accounts, passwords, or form submissions are persisted. Add ASP.NET Core Identity and a database before using authentication in production.

## Run locally (PowerShell)
Install the .NET 10 SDK, then from this folder:

```powershell
dotnet restore
dotnet run
```

Open the URL printed by `dotnet run`.

## Build and run with Docker

```powershell
docker build -t bigboss: v1 .
```

If PowerShell reports an invalid tag, use this exact command instead:

```powershell
docker build -t bigboss:v1 .
docker run --name bigboss-container -p 8080:8080 -d bigboss:v1
```

Open http://localhost:8080

Health check: http://localhost:8080/healthz

Stop and remove:

```powershell
docker stop bigboss-container
docker rm bigboss-container
```

## Push to Azure Container Registry (example)

Replace `YOUR_ACR_NAME` with your ACR name:

```powershell
az acr login --name YOUR_ACR_NAME
docker tag bigboss:v1 YOUR_ACR_NAME.azurecr.io/bigboss:v1
docker push YOUR_ACR_NAME.azurecr.io/bigboss:v1
```

The Dockerfile uses a multi-stage build: the .NET SDK image compiles/publishes the app, and the smaller ASP.NET runtime image runs it on port 8080.
