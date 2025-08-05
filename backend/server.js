import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import connectDB from "./config/db.js";
import productRoutes from "./routes/ProductRoutes.js"
import cartRoutes from "./routes/CartRoutes.js";
import errorMiddleware from "./middleware/error.js"

const app = express();
dotenv.config()

app.use(express.json());
app.use(cors());

connectDB();

const port = process.env.PORT;

app.use('/api/v1/products', productRoutes);
app.use('/api/v1/cart', cartRoutes);

app.use(errorMiddleware);

app.listen(port, () => {
    console.log(`Your server is running on port ${port}`)
})