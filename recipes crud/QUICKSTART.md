# Quick Start Guide

## 🚀 Quick Setup (3 Steps)

### 1. Install Dependencies
```bash
npm install
```

### 2. Configure Environment
Copy `.env.example` to `.env` and update MongoDB connection:
```bash
# Windows PowerShell
Copy-Item .env.example .env

# Linux/Mac
cp .env.example .env
```

Edit `.env` file:
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/recipe-app
NODE_ENV=development
```

### 3. Start Server
```bash
npm run dev
```

Server will run at: `http://localhost:5000`

---

## 📡 Test API Endpoints

### Using Postman
1. Import `Recipe_API.postman_collection.json`
2. Set base_url to `http://localhost:5000`
3. Test all endpoints

### Using cURL

**Create Recipe:**
```bash
curl -X POST http://localhost:5000/api/recipes \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Chocolate Chip Cookies",
    "ingredients": ["2 cups flour", "1 cup butter", "2 cups chocolate chips"],
    "instructions": "Mix and bake at 350F for 12 minutes",
    "prepTime": 15,
    "cookTime": 12,
    "servings": 24,
    "category": "dessert",
    "difficulty": "easy"
  }'
```

**Get All Recipes:**
```bash
curl http://localhost:5000/api/recipes
```

**Get Recipe by ID:**
```bash
curl http://localhost:5000/api/recipes/{recipe_id}
```

**Update Recipe:**
```bash
curl -X PUT http://localhost:5000/api/recipes/{recipe_id} \
  -H "Content-Type: application/json" \
  -d '{"servings": 30}'
```

**Delete Recipe:**
```bash
curl -X DELETE http://localhost:5000/api/recipes/{recipe_id}
```

---

## 🗄️ MongoDB Setup

### Option 1: Local MongoDB
1. Install MongoDB Community Edition
2. Start MongoDB service
3. Use connection string: `mongodb://localhost:27017/recipe-app`

### Option 2: MongoDB Atlas (Cloud)
1. Create account at [mongodb.com/atlas](https://www.mongodb.com/atlas)
2. Create a free cluster
3. Get connection string
4. Update `.env` with Atlas connection string

---

## 📝 API Endpoints Summary

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/recipes` | Create recipe |
| GET | `/api/recipes` | Get all recipes |
| GET | `/api/recipes?category=dessert` | Filter by category |
| GET | `/api/recipes?difficulty=easy` | Filter by difficulty |
| GET | `/api/recipes?search=chocolate` | Search by name |
| GET | `/api/recipes/:id` | Get recipe by ID |
| PUT | `/api/recipes/:id` | Update recipe |
| DELETE | `/api/recipes/:id` | Delete recipe |

---

## 🐛 Troubleshooting

**MongoDB Connection Error:**
- Ensure MongoDB is running
- Check connection string in `.env`
- Verify network access (for Atlas)

**Port Already in Use:**
- Change PORT in `.env` file
- Or kill process using port 5000

**Module Not Found:**
- Run `npm install` again
- Delete `node_modules` and reinstall

---

For full documentation, see [README.md](README.md)
