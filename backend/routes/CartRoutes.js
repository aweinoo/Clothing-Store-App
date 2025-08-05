import express from "express";
import { addProduct, changeQuantity, deleteProduct, getCart } from "../controllers/CartController.js";

const router= express.Router();

router
    .route("/")
    .post(addProduct)
    .put(changeQuantity)
    .delete(deleteProduct)
    .get(getCart);

export default router