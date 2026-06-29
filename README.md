# CampusFlow

AI-powered smart campus platform — manage academics, campus life, and collaboration from one place.

## Stack
- **Frontend:** React + Vite, Tailwind CSS, React Router, Framer Motion, Axios
- **Backend:** Node.js + Express
- **Database/Auth/Storage:** Supabase (PostgreSQL, Auth, Storage)
- **Deploy:** Vercel (frontend) + Render (backend)

## Structure

```
campusflow/
├── frontend/        React app (Vite)
├── backend/         Express API
├── database/        SQL schema for Supabase
└── README.md
```

## Build plan (followed step by step)

1. ✅ Complete folder structure
2. Install all dependencies
3. Create the React frontend (routing, layout, theming)
4. Create the Express backend (middleware, error handling)
5. Connect Supabase (auth, DB, storage)
6. Build authentication (email/password + Google, JWT, RBAC)
7. Build dashboard shell (sidebar, role-based views)
8. Build each feature one by one (notes, assignments, attendance, timetable,
   events, study groups, lost & found, notifications, AI summarizer, AI chat,
   admin analytics)
9. Test APIs
10. Deploy to Vercel and Render

## Getting started (once dependencies are installed in Step 2)

```bash
# Frontend
cd frontend
npm install
cp .env.example .env   # fill in Supabase URL/anon key
npm run dev

# Backend
cd backend
npm install
cp .env.example .env   # fill in Supabase service role key, JWT secret
npm run dev
```
