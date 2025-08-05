import mongoose from "mongoose";

const cartItemSchema = new mongoose.Schema({
    productId : {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Products",
        required: true
    },
    name: String,
    image: String,
    price: Number,
    size: String,
    color: String,
    quantity: {
        type: Number,
        default: 1
    }
},
{_id: false}
)

const cartSchema = new mongoose.Schema({
    products: [cartItemSchema],
    totalPrice: {
        type: Number,
        required: true,
        default: 0
    },
}, {timestamps: true})

export default mongoose.model("Cart", cartSchema)