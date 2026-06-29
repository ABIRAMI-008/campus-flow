// App.jsx — root component.
// In Step 7 (Dashboard) and Step 8 (Features) this will be replaced with
// <Routes> wired to routes/AppRoutes.jsx, AuthContext, and ThemeContext.
// Left intentionally minimal here so Step 1 stays focused on structure only.

function App() {
  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-brand-50 to-white dark:from-gray-900 dark:to-gray-950 text-gray-800 dark:text-gray-100">
      <div className="text-center">
        <h1 className="text-3xl font-semibold">CampusFlow</h1>
        <p className="mt-2 text-sm text-gray-500 dark:text-gray-400">
          Project scaffold ready — pages and routes land in upcoming steps.
        </p>
      </div>
    </div>
  )
}

export default App
