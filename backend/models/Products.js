import mongoose from "mongoose";

const productSchema = new mongoose.Schema({
    name: {
        type: String,
        required: true,
        trim: true
    },
    description: {
        type: String,
        required: true,
    },
    price: {
        type: Number,
        required: true,
    },
    discountPrice: Number,
    countInStock: {
        type: Number,
        required: true,
        default: 0,
    },
    sku: {
        type: String,
        required: true,
        unique: true
    },
    category:{
        type: String,
        required: true,
    },
    sizes: {
        type: [String],
        required: true
    },
    colors: {
        type: [String],
        required: true
    },
    collections: {
        type: String,
        required: true,
    },
    material: String,
    gender: {
        type: String,
        enum: ["men", "women", "kids"]
    },
    images: [{
        url: {
            type: String,
            required: true
        },
        altText: String
    }],
    isFeatured: {
        type: Boolean,
        default: false
    },
    isPublished: {
        type: Boolean,
        default: false
    },
    tags: [String],
    metaTitle: String,
    metaDescription: String,
    metaKeywords: [String],
    dimensions: {
        length: Number,
        width: Number,
        height: Number
    },
    weight: Number
},
    {timestamps: true}
)

export default mongoose.model("Product", productSchema)