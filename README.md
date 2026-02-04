📖 Project Overview

WARDE is a full-stack e-commerce web application specialized in selling flowers, plants, and gifts.
The project is designed using a Decoupled Architecture, where the frontend and backend operate independently, ensuring scalability, maintainability, and high performance.

Frontend: React.js with Material UI (MUI)

Backend: Spring Boot (Java)

Database: PostgreSQL

The system delivers a smooth shopping experience through dynamic data fetching, modern UI components, and a clean architectural design.


✨ Key Features

Dynamic Hero Slider
Interactive homepage slider showcasing featured collections with smooth transitions.

Live Backend Integration
Product data (names, prices, images) fetched dynamically from PostgreSQL via RESTful APIs.

Advanced UI/UX
Built entirely with Material UI (MUI), featuring responsive layouts, elegant cards, and intuitive icons.

Product Categories & Filtering
Products organized into:

🌿 Plants

🌸 Flowers

🎁 Gifts

Wishlist & Cart Management
Users can add products to cart or save them to a wishlist.



🛠️ Technical Stack
Frontend

React.js (Functional Components)

React Hooks: useState, useEffect

React Router

Axios for API communication

Material UI (MUI)

Backend

Spring Boot (Java)

RESTful API Architecture

Maven for dependency management

Database

PostgreSQL

Relational schema with constraints

55+ product records with category relationships



🔁 Frontend Logic & Routing

App.jsx
Central controller handling routing and global state using Context Providers (Shop, Cart, Favorites).

Products.jsx
Fetches product data dynamically from the backend using Axios and displays it with MUI Cards.

ProductDetail.jsx
Implements dynamic routing to display detailed product information based on product ID.




🧩 State Management & Design

Global State Management
Implemented using React Context API:

CartContext

FavoritesContext

UI/UX Principles

Mobile-first responsive design

Accessibility-friendly layout

Consistent visual hierarchy

Custom MUI theme with floral colors (e.g. #d81b60)




📚 Research & Learning Outcomes

Throughout this project, extensive learning was achieved in:

Frontend–Backend Communication
Handling asynchronous API calls using Axios inside useEffect.

Database Design
Creating a normalized PostgreSQL schema with constraints (Foreign Keys, Checks).

CORS & Integration Challenges
Managing CORS configurations and synchronizing API responses with React state.

This project significantly enhanced practical skills in full-stack integration, professional UI design, and scalable architecture.
