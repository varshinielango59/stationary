const mongoose = require('mongoose');
const Product = require('./models/Product');

const sampleProducts = [
    {
        name: 'Premium Notebook Set',
        description: 'High-quality A5 notebooks with linen covers. Perfect for journaling or sketching.',
        price: 24.99,
        category: 'Notebooks',
        image: 'https://images.unsplash.com/photo-1544816155-12df9643f363',
        rating: 4.8,
        stock: 50,
        delivery: 'Free Delivery'
    },
    {
        name: 'Artist Sketch Pad',
        description: 'Heavyweight paper for various dry media. Ideal for professional artists.',
        price: 19.99,
        category: 'Art Supplies',
        image: 'https://images.unsplash.com/photo-1513364776144-60967b0f800f',
        rating: 4.9,
        stock: 30,
        delivery: 'Ships in 2 days'
    },
    {
        name: 'Complete Study Guide',
        description: 'Comprehensive guide covering major academic subjects.',
        price: 34.99,
        category: 'Books',
        image: 'https://images.unsplash.com/photo-1532012197267-da84d127e765',
        rating: 4.7,
        stock: 15,
        delivery: 'Free Delivery'
    },
    {
        name: 'Mechanical Pencil Set',
        description: 'Professional grade mechanical pencils with assorted lead sizes.',
        price: 12.50,
        category: 'Instruments',
        image: 'https://images.unsplash.com/photo-1516245834210-c4c142787335',
        rating: 4.5,
        stock: 100
    }
];

const seedDB = async () => {
    try {
        await mongoose.connect("mongodb://127.0.0.1:27017/store");
        console.log("Connected to MongoDB for seeding...");

        await Product.deleteMany({});
        console.log("Cleared existing products.");

        await Product.insertMany(sampleProducts);
        console.log("Sample products added!");

        mongoose.connection.close();
    } catch (error) {
        console.error("Seeding error:", error);
    }
};

seedDB();
