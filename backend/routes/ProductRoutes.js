import express from "express";
import { addBulkProducts, createProduct, deleteAllProducts, getFilterData, getProductById, getProducts } from "../controllers/ProductController.js";
import { upload } from "../utils/uploadFiles.js";

const router = express.Router()

router.route("/add").post(upload.array('images', 10), createProduct)
router.route("/filters").get(getFilterData)
router.route("/").get(getProducts).delete(deleteAllProducts);
router.route("/:id").get(getProductById)
router.route("/add/bulk").post(addBulkProducts)

export default router;