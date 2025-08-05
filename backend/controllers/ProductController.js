import Products from "../models/Products.js";
import catchAsyncErrors from "../middleware/catchAsyncError.js";
import ErrorHandler from "../utils/errorHandler.js";
import mongoose from "mongoose";
import { uploadToCloudinary } from "../utils/uploadFiles.js";
import { fileURLToPath } from 'url';
import path, { dirname } from 'path';
import fs from 'fs';

const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);

export const createProduct = catchAsyncErrors(async (req, res, next) => {
    try{
        const {
            name,
            description,
            price,
            discountPrice,
            countInStock,
            sku,
            category,
            sizes,
            colors,
            collections,
            material,
            gender,
            isFeatured,
            isPublished,
            tags,
            dimensions,
            weight,
        } = req.body;

        let imageUrls = [];
        let images = []

        if (req.files && req.files.length > 0){
            const uploadPromises = req.files.map((file) => uploadToCloudinary(file.buffer));
            imageUrls = await Promise.all(uploadPromises);

            images = imageUrls.map((url) => ({
                url,
                altText: name
            }))            
        } else {
            return next(new ErrorHandler("Image file(s) not found", 400))
        }

        const product = new Products({
            name,
            description,
            price,
            discountPrice,
            countInStock,
            sku,
            category,
            sizes,
            colors,
            collections,
            material,
            gender,
            images,
            isFeatured,
            isPublished,
            tags,
            dimensions,
            weight,
        })

        const createdProduct = await product.save();

        res.status(201).json({
            success: true,
            createdProduct
        })
    }catch(err){
        console.error(err);
        res.status(500).json({
            success: false,
            message: "Internal server error"
        })
    }
})

export const addBulkProducts = catchAsyncErrors(async (req, res, next) => {
    try {
        const productsFilePath = path.join(__dirname, '../utils/products.json');
        const productsData = fs.readFileSync(productsFilePath, 'utf8');
        const products = JSON.parse(productsData);
        const insertedProducts = await Products.insertMany(products);

        res.status(201).json({
            message: 'Products added successfully!',
            products: insertedProducts
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({
            message: 'Failed to add products',
            error: error.message
        });
    }
});

//filtering product
export const getProducts = catchAsyncErrors(async (req, res, next) => {
    try{
        const {
            collection,
            size,
            color,
            gender,
            minPrice,
            maxPrice,
            tag,
            sortBy,
            search,
            category,
            material,
            limit,
            availability,
            page
        } = req.query;

        let query = {}

        if (collection && collection.toLowerCase()!== "all"){
            query.collections = collection
        }

        if (category && category.toLowerCase()!== "all"){
            query.category = {$in: category.split(",")}
        }

        if (material){
            query.material = material
        }

        if (size){
            query.sizes = {$in: size.split(",")}
        }

        if (color){
            query.colors = {$in: color.split(",")}
        }

        if (gender){
            query.gender = gender;
        }

        if (tag && tag.toLowerCase() !== "all"){
            query.tags = {$in: tag.split(",")}
        }

        if (availability && availability.toLowerCase() !== "available"){
            query.countInStock = { $gt: 0 };
        }

        if (availability && availability.toLowerCase() !== "out of stock"){
            query.countInStock = { $eq: 0};
        }

        if (minPrice || maxPrice) {
            query.price = {}
            if (minPrice) query.price.$gte = Number(minPrice);
            if (maxPrice) query.price.$lte = Number(maxPrice);
        }

        if (search){
            query.$or = [
                {name: {$regex: search, $options: "i"}},
                {description: {$regex: search, $options: "i"}},
                {category: {$regex: search, $options: "i"}},
                {gender: {$regex: search, $options: "i"}},
            ]
        }

        let sort = {}

        if (sortBy){
            switch(sortBy){
                case "priceASC":
                    sort = {price:1};
                    break;
                case "priceDESC":
                    sort = {price:2};
                    break;
                default:
                    break;
            }
        }

        const skip = (page-1)*Number(limit);
        const numOfProducts = await Products.countDocuments(query);
        let products = await Products.find(query).sort(sort).skip(skip).limit(Number(limit));
        const showing = products.length
        // console.log(req.query)
        if (showing === 0){
            return next(new ErrorHandler("Nothing is here...", 404))
        }

        res.status(200).json({
            success: true,
            products,
            numOfProducts,
            showing,
            currentPage: page,
            totalPages: Math.ceil(numOfProducts / Number(limit))
        })

    } catch(err){
        console.error(err);
        res.status(500).json({
            success: false,
            message: "Internal Server Error"
        })
    }
})


export const getProductById = catchAsyncErrors(async (req, res, next) => {
    try {
        const {id} = req.params

        console.log(id)

        if (!mongoose.Types.ObjectId.isValid(id)) {
            return next(new ErrorHandler("Invalid product ID", 400));
        }

        const product = await Products.findById(id);
        // console.log(product);

        if (!product){
            return next(new ErrorHandler("Product not found", 404))
        }

        res.status(200).json({
            success:true,
            product
        })
    } catch (error) {
        console.error(error);
        res.status(500).json({
            success: false,
            message: "Internal Server Error"
        })
    }
})

export const deleteAllProducts = catchAsyncErrors(async (req, res, next) => {
    try {
        const result = await Products.deleteMany({});
        return res.status(200).json({
            success: true,
            message: 'Product collection has been emptied'
        })
    } catch (err) {
        console.error(err);
        return res.status(500).json({
            success: false,
            message: 'Internal server error'
        })
    }
})

export const getFilterData = catchAsyncErrors(async (req, res, next) => {
    try {
        const collection = await Products.distinct("collections");
        const size = await Products.distinct("sizes");
        const color = await Products.distinct("colors");
        const gender = await Products.distinct("gender");
        const category = await Products.distinct("category");
        const material = await Products.distinct("material");
        const tags = await Products.distinct("tags");
    
        const availableCount = await Products.countDocuments({ stock: { $gt: 0 } });
        const totalCount = await Products.countDocuments();
        const outOfStockCount = totalCount - availableCount;
    
        const availability = [
            {name: 'available', value: outOfStockCount}, 
            {name: 'outOfStock', value: availableCount}
        ]
        const maxPriceDoc = await Products.findOne().sort({ price: -1 }).select("price");
        const maxPrice = maxPriceDoc?.price || 1000;
    
        res.status(200).json({
            success: true,
            filters: {
                size,
                availability,
                category,
                color,
                maxPrice,
                collection,
                tags,
                gender,
                material,
            },
      });
  
    } catch (err) {
      console.error(err);
      res.status(500).json({
        success: false,
        message: 'Internal Server Error',
      });
    }
  });  