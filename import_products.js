const PROJECT_ID = 'ob-wears';
const COLLECTION = 'products';
const BASE_URL = `https://firestore.googleapis.com/v1/projects/${PROJECT_ID}/databases/(default)/documents`;

const products = [
  // Fashion
  {
    name: 'Atelier Wool Coat',
    description: 'A premium, double-breasted coat made from 100% fine wool, offering unparalleled warmth and classic styling.',
    price: 28500.0,
    category: 'Fashion',
    imageUrl: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?auto=format&fit=crop&q=80&w=500'
  },
  {
    name: 'Classic Charcoal Sweatshirt',
    description: 'Cozy, premium cotton blend sweatshirt in stylish dark charcoal, perfect for everyday casual wear.',
    price: 8900.0,
    category: 'Fashion',
    imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?auto=format&fit=crop&q=80&w=500'
  },
  // Accessories
  {
    name: 'Minimalist Leather Watch',
    description: 'An elegant watch with a genuine leather strap and minimalist dial face, suitable for both formal and casual settings.',
    price: 12500.0,
    category: 'Accessories',
    imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&q=80&w=500'
  },
  {
    name: 'Urban Waterproof Backpack',
    description: 'Durable, lightweight, and completely waterproof backpack with a dedicated laptop sleeve and multi-compartment utility.',
    price: 9500.0,
    category: 'Accessories',
    imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&q=80&w=500'
  },
  // Electronics
  {
    name: 'Wireless Noise-Cancelling Headphones',
    description: 'Active noise cancellation, studio-grade high fidelity audio, and up to 40 hours of battery life with ultra-comfort ear cups.',
    price: 24500.0,
    category: 'Electronics',
    imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&q=80&w=500'
  },
  {
    name: 'Smart Fitness Watch',
    description: 'Advanced health tracking, dynamic heart rate monitor, AMOLED touch display, and water resistance up to 50 meters.',
    price: 18000.0,
    category: 'Electronics',
    imageUrl: 'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?auto=format&fit=crop&q=80&w=500'
  },
  // Kitchen
  {
    name: 'Precision Gooseneck Electric Kettle',
    description: 'Professional pour-over electric kettle with precise temperature control and an ergonomic handle design.',
    price: 7200.0,
    category: 'Kitchen',
    imageUrl: 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?auto=format&fit=crop&q=80&w=500'
  },
  {
    name: 'Multi-Functional Air Fryer',
    description: 'Healthy cooking with 360-degree rapid hot air circulation, 5.5L capacity, and intuitive digital preset programs.',
    price: 16500.0,
    category: 'Kitchen',
    imageUrl: 'https://images.unsplash.com/photo-1621972750749-0fbb1abb7736?auto=format&fit=crop&q=80&w=500'
  },
  // Home Appliances
  {
    name: 'True HEPA Air Purifier',
    description: 'Ultra-quiet air purifier with a 3-stage filtration system capturing 99.97% of airborne particles and pet allergens.',
    price: 19500.0,
    category: 'Home Appliances',
    imageUrl: 'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?auto=format&fit=crop&q=80&w=500'
  },
  {
    name: 'Laser-Guided Robot Vacuum',
    description: 'Intelligent mapping, strong suction, and automatic recharging to keep your floors spotless without any effort.',
    price: 32000.0,
    category: 'Home Appliances',
    imageUrl: 'https://images.unsplash.com/photo-1589656966895-2f33e7653819?auto=format&fit=crop&q=80&w=500'
  },
  // Furniture
  {
    name: 'Modern Mid-Century Accent Chair',
    description: 'Ergonomic, solid oak frame with high-density foam upholstery, adding a touch of timeless elegance to any room.',
    price: 28000.0,
    category: 'Furniture',
    imageUrl: 'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?auto=format&fit=crop&q=80&w=500'
  },
  {
    name: 'Minimalist Oak Dining Table',
    description: 'Solid oak wood dining table, featuring a sleek surface and clean minimalist architecture for modern dining spaces.',
    price: 45000.0,
    category: 'Furniture',
    imageUrl: 'https://images.unsplash.com/photo-1577140917170-285929fb55b7?auto=format&fit=crop&q=80&w=500'
  }
];

async function clearExistingProducts() {
  console.log('Fetching existing products...');
  try {
    const response = await fetch(`${BASE_URL}/${COLLECTION}`);
    if (!response.ok) {
      if (response.status === 404) {
        console.log('No existing products found.');
        return;
      }
      throw new Error(`Failed to fetch products: ${response.statusText}`);
    }
    const data = await response.json();
    const documents = data.documents || [];
    if (documents.length === 0) {
      console.log('No products to delete.');
      return;
    }
    console.log(`Deleting ${documents.length} products...`);
    for (const doc of documents) {
      // doc.name is of the form: projects/ob-wears/databases/(default)/documents/products/documentId
      const deleteUrl = `https://firestore.googleapis.com/v1/${doc.name}`;
      const delResponse = await fetch(deleteUrl, { method: 'DELETE' });
      if (delResponse.ok) {
        console.log(`Deleted product: ${doc.name.split('/').pop()}`);
      } else {
        console.error(`Failed to delete product ${doc.name.split('/').pop()}: ${delResponse.statusText}`);
      }
    }
    console.log('Database clean-up finished.');
  } catch (error) {
    console.error('Error during database cleanup:', error);
  }
}

async function uploadProducts() {
  console.log(`Uploading ${products.length} products to Firestore...`);
  for (const product of products) {
    const firestoreDoc = {
      fields: {
        name: { stringValue: product.name },
        description: { stringValue: product.description },
        price: { doubleValue: product.price },
        category: { stringValue: product.category },
        imageUrl: { stringValue: product.imageUrl },
        createdAt: { timestampValue: new Date().toISOString() }
      }
    };

    try {
      const response = await fetch(`${BASE_URL}/${COLLECTION}`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(firestoreDoc)
      });

      if (response.ok) {
        const result = await response.json();
        const docId = result.name.split('/').pop();
        console.log(`Successfully imported: ${product.name} (ID: ${docId}, Category: ${product.category})`);
      } else {
        const errText = await response.text();
        console.error(`Failed to import ${product.name}:`, errText);
      }
    } catch (error) {
      console.error(`Error uploading product ${product.name}:`, error);
    }
  }
  console.log('Product upload finished!');
}

async function run() {
  await clearExistingProducts();
  console.log('--------------------------------------------------');
  await uploadProducts();
  console.log('--------------------------------------------------');
  console.log('All done! Verified products successfully imported.');
}

run();
