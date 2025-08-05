import Cart from "../models/Cart.js";
import Products from "../models/Products.js";
import catchAsyncErrors from "../middleware/catchAsyncError.js";
import ErrorHandler from "../utils/errorHandler.js";

export const addProduct = catchAsyncErrors(async(req, res, next) => {
    try {
        const {productId, size, quantity, color} = req.body
        const product = await Products.findById(productId);

        if (!product) return next(new ErrorHandler("Product not found", 404));

        const cart = await Cart.findOne();

        if (cart) {
            const productIndex = cart.products.findIndex(
                (p) => p.productId.toString() === productId && p.size === size && p.color === color
            );

            if (productIndex > -1){
                cart.products[productIndex].quantity += quantity;
            } else {
                cart.products.push({
                    productId,
                    name: product.name,
                    image: product.images[0].url,
                    price: product.price,
                    size,
                    color,
                    quantity
                })
            }

            cart.totalPrice = cart.products.reduce((acc, item) => acc+item.price*item.quantity, 0);

            await cart.save();
            return res.status(200).json({
                success: true,
                message: "Product added successfully",
                cart
            })
        } else {
            const newCart = await Cart.create({
                products: {
                    productId,
                    name: product.name,
                    image: product.images[0].url,
                    price: product.price,
                    size,
                    color,
                    quantity
                },
                totalPrice: product.price * quantity
            });

            res.status(201).json({
                success: true,
                message: "Cart created successfully",
                cart: newCart
            })
        }

    } catch (error) {
        console.error(error);
        res.status(500).json({
            success: false,
            message: "Internal Server Error"
        })
    }
})

export const changeQuantity = catchAsyncErrors(async(req, res, next) => {
    try {
        const {productId, size, quantity, color} = req.body;

        // console.log(req.body)

        let cart = await Cart.findOne();
        if (!cart) return next(new ErrorHandler("Cart not found", 404));

        const productIndex = cart.products.findIndex((p) => p.productId.toString() === productId && p.size === size && p.color === color);

        if (productIndex<0) return next(new ErrorHandler("Product not found", 404));

        if (quantity>0) {cart.products[productIndex].quantity = quantity;}
        else {cart.products.splice(productIndex, 1);}

        cart.totalPrice = cart.products.reduce((acc, item) => acc+item.price*item.quantity, 0);
        await cart.save();

        res.status(200).json({
            success: true,
            cart
        })

    } catch (err) {
        console.error(err);
        res.status(500).json({
            success:false,
            message: "Internal server error"
        })
    }
})

export const deleteProduct = catchAsyncErrors(async(req, res, next) => {
    try {
        // console.log(req.body)
        const {productId, size, color} = req.body;        

        let cart = await Cart.findOne()
        if (!cart) return next(new ErrorHandler("Cart not found", 404));

        const productIndex = cart.products.findIndex((p) => p.productId.toString() === productId && p.size === size && p.color === color);
        if (productIndex<0) return next(new ErrorHandler("Product not found", 404));

        cart.products.splice(productIndex, 1);
        cart.totalPrice = cart.products.reduce((acc, item) => acc + item.price * item.quantity, 0);

        await cart.save();
        res.status(200).json({
            success: true,
            cart
        })
    } catch (err) {
        console.error(err);
        res.status(500).json({
            success: false,
            message: 'Internal server error'
        })
    }
})

export const getCart = catchAsyncErrors(async(req, res, next) => {
    try {
       let cart = await Cart.findOne()
       if (!cart) return next(new ErrorHandler("Cart is empty", 404));
       
       return res.status(200).json({
        success: true,
        cart
       })
    } catch (err) {
        console.log(err);
        res.status(500).json({
            success: false,
            message: 'Internal Server Error'
        })
    }
})