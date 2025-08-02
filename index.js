const express = require("express");

const PORT = 3000;

const app=express();

app.get("/",(req,res)=>{
    return res.json({
        status:"Success",
        message:"Hello from express server",
    })
});

app.listen(PORT,()=>console.log(`Server started on PORT ${PORT}`))