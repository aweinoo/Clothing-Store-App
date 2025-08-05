import {v2 as cloudinary} from "cloudinary";
import dotenv from 'dotenv';
// import fs from 'fs';
// import path from "path";

dotenv.config();

cloudinary.config({
    cloud_name: process.env.CLOUDINARY_CLOUD_NAME,
    api_key: process.env.CLOUDINARY_API_KEY,
    api_secret: process.env.CLOUDINARY_API_SECRET
})

// const uploadFolder = './products'; // your local folder with 248 images

// fs.readdirSync(uploadFolder).forEach(async (file) => {
//     const publicId = `products/${path.parse(file).name}`; // "products/1.1", "products/2.1", etc.

//     await cloudinary.uploader.upload(path.join(uploadFolder, file), {
//         public_id: publicId
//     })
//     .then(res => console.log('Uploaded:', res.secure_url))
//     .catch(err => console.error('Error uploading', file, err));
// });

export default cloudinary