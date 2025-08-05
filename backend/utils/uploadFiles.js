import multer from 'multer';
import cloudinary from '../config/cloudinary.js';

const storage = multer.memoryStorage()
export const upload = multer({storage});

export function uploadToCloudinary(fileBuffer){
    return new Promise((resolve, reject) => {
        const stream = cloudinary.uploader.upload_stream(
            {folder: 'products'},
            (err, res) => {
                if (err) return reject(err);
                resolve(res.secure_url);
            }
        )

        stream.end(fileBuffer)
    })
}