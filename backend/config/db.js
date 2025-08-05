import mongoose from "mongoose";
import dotenv from "dotenv";

dotenv.config()

// console.log(process.env.MONGO_URL)
export default async function connectDB(){
    try{
        await mongoose.connect(process.env.MONGO_URL);
        console.log(`Your database is connected successfully`);
    } catch(err){
        console.error(err);
        process.exit(1);
    }
}