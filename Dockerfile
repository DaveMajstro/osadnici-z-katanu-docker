# Použijeme stabilní Node.js
FROM node:18

# Vytvoříme složku pro aplikaci
WORKDIR /app

# Zkopírujeme package.json a nainstalujeme závislosti
COPY package*.json ./
RUN npm install

# Zkopírujeme zbytek souborů (server.js, index.html atd.)
COPY . .

# Nastavíme port (Koyeb používá 8080 nebo port z proměnné)
ENV PORT=8080
EXPOSE 8080

# Spustíme hru
CMD ["node", "server.js"]
