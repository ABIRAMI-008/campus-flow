import express from 'express'
import cors from 'cors'
import helmet from 'helmet'
import morgan from 'morgan'

// Express app configuration.
// Route modules (auth, users, resources, assignments, attendance, events,
// study-groups, notifications, lost-found, ai) are mounted here starting
// in Step 6 (Authentication) and continuing through Step 8 (Features).

const app = express()

app.use(helmet())
app.use(
  cors({
    origin: process.env.CLIENT_URL || 'http://localhost:5173',
    credentials: true,
  })
)
app.use(morgan('dev'))
app.use(express.json())
app.use(express.urlencoded({ extended: true }))

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', service: 'campusflow-backend' })
})

// 404 fallback
app.use((req, res) => {
  res.status(404).json({ error: 'Route not found' })
})

// Centralized error handler (expanded in Step 6 with custom AppError class)
app.use((err, req, res, next) => {
  console.error(err)
  res.status(err.status || 500).json({ error: err.message || 'Internal server error' })
})

export default app
