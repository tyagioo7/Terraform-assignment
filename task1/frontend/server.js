require("dotenv").config();

const path = require("path");
const express = require('express');

const app = express()


app.use(express.json())

const PORT = process.env.PORT || 3000;

const BACKEND_URL = process.env.BACKEND_URL || "http://localhost:5000";

app.use(express.static(path.join(__dirname, 'public')))


app.post('/api/data', async (req, res) => {
    try {

        const response = await fetch(`${BACKEND_URL}/api/data`, {
            method: "POST",
            headers: {
                "Content-type": "application/json"
            },
            body: JSON.stringify(req.body)
        })

        const data = await response.json()

        return res.status(response.status || 200).json(data)
    } catch (error) {
        return res.status(502).json({
            message: "backend unreachable",
            error: error.message
        })

    }
})

app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);

});


