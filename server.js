const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/api/health', (req, res) => {
    res.json({ 
        status: "UP", 
        message: "L'API NodeJS fonctionne comme un charme !",
        environment: "AWS EC2 via Docker & Jenkins"
    });
});

app.listen(PORT, () => {
    console.log(`Application démarrée sur le port ${PORT}`);
});