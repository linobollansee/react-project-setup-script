# Interactive React Project Setup Script
# Automated setup for a complete React application with modern tooling

Write-Host "================================" -ForegroundColor Cyan
Write-Host "React Project Setup Script" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "This script will create a complete React project with:" -ForegroundColor Yellow
Write-Host "  - Vite build tool" -ForegroundColor White
Write-Host "  - React Router for navigation" -ForegroundColor White
Write-Host "  - Custom React hooks" -ForegroundColor White
Write-Host "  - Context API implementation" -ForegroundColor White
Write-Host "  - Form handling with validation" -ForegroundColor White
Write-Host "  - API integration setup" -ForegroundColor White
Write-Host "  - Example components and pages" -ForegroundColor White
Write-Host ""

# Function to pause and wait for user input
function Pause-Step {
    param(
        [string]$Message = "Press Enter to continue..."
    )
    Write-Host ""
    Write-Host $Message -ForegroundColor Green
    $null = Read-Host
}

# Function to show what's about to happen
function Show-Step {
    param(
        [string]$Title,
        [string]$Description
    )
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Magenta
    Write-Host "STEP: $Title" -ForegroundColor Magenta
    Write-Host "========================================" -ForegroundColor Magenta
    Write-Host $Description -ForegroundColor White
}

# Get project name
Write-Host "Enter your project name (default: my-react-app): " -ForegroundColor Yellow -NoNewline
$projectName = Read-Host
if ([string]::IsNullOrWhiteSpace($projectName)) {
    $projectName = "my-react-app"
}

Write-Host ""
Write-Host "Project will be created with the following name: $projectName" -ForegroundColor Cyan

Write-Host ""
Write-Host "Project name set to: $projectName" -ForegroundColor Cyan
Pause-Step

# Step 1: Check Node.js
Show-Step -Title "Checking Prerequisites" -Description "Verifying Node.js and npm installation on your system..."
Pause-Step

Write-Host "Checking for Node.js..." -ForegroundColor Cyan
try {
    $nodeVersion = node --version
    Write-Host "[SUCCESS] Node.js is installed: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Node.js is not installed!" -ForegroundColor Red
    Write-Host "Please download and install Node.js from: https://nodejs.org" -ForegroundColor Yellow
    Write-Host "Node.js is required to run this setup script." -ForegroundColor Yellow
    exit 1
}

Write-Host "Checking for npm..." -ForegroundColor Cyan
try {
    $npmVersion = npm --version
    Write-Host "[SUCCESS] npm is installed: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] npm is not installed!" -ForegroundColor Red
    Write-Host "npm should come bundled with Node.js. Please reinstall Node.js." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "All prerequisites are satisfied!" -ForegroundColor Green

Pause-Step

# Step 2: Create React App with Vite
Show-Step -Title "Creating React Project" -Description "Initializing a new React project using Vite as the build tool. Vite provides fast HMR and optimized builds."
Pause-Step

Write-Host "Checking if project directory already exists..." -ForegroundColor Cyan
if (Test-Path $projectName) {
    Write-Host "[WARNING] Directory '$projectName' already exists!" -ForegroundColor Yellow
    Write-Host "Would you like to delete it and start fresh? (y/n): " -ForegroundColor Yellow -NoNewline
    $deleteExisting = Read-Host
    if ($deleteExisting -eq 'y' -or $deleteExisting -eq 'Y') {
        Write-Host "Deleting existing directory..." -ForegroundColor Cyan
        Remove-Item -Path $projectName -Recurse -Force
        Write-Host "[SUCCESS] Existing directory removed." -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Cannot proceed with existing directory. Please choose a different project name or delete the directory manually." -ForegroundColor Red
        exit 1
    }
}

Write-Host "Executing: npm create vite@latest $projectName -- --template react" -ForegroundColor Cyan
Write-Host "This may take a moment..." -ForegroundColor Gray
Write-Host ""

# Use npm with -y flag to skip all prompts
npm init vite@latest $projectName -- --template react -y

# Check if project was created successfully
if (-not (Test-Path $projectName)) {
    Write-Host ""
    Write-Host "[ERROR] Failed to create project!" -ForegroundColor Red
    Write-Host "Please check your internet connection and try again." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "[SUCCESS] Project structure created successfully!" -ForegroundColor Green

# Verify it's a React project
if (-not (Test-Path "$projectName/src/main.jsx")) {
    Write-Host ""
    Write-Host "[ERROR] Project was not created with React template!" -ForegroundColor Red
    Write-Host "Found main.ts instead of main.jsx. Please try again." -ForegroundColor Yellow
    exit 1
}

Write-Host "[SUCCESS] Verified React template is correctly installed." -ForegroundColor Green
Pause-Step

# Step 3: Navigate to project
Show-Step -Title "Navigating to Project Directory" -Description "Changing working directory to the newly created project folder: $projectName"
Pause-Step

Write-Host "Navigating to: $projectName" -ForegroundColor Cyan
Set-Location $projectName
Write-Host "[SUCCESS] Current directory: $(Get-Location)" -ForegroundColor Green
Pause-Step

# Step 4: Install dependencies
Show-Step -Title "Installing Base Dependencies" -Description "Installing the base React and Vite dependencies defined in package.json. This includes React, ReactDOM, and development tools."
Pause-Step

Write-Host "Executing: npm install" -ForegroundColor Cyan
Write-Host "Installing packages... This may take a few minutes." -ForegroundColor Gray
Write-Host ""
npm install

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "[ERROR] Failed to install base dependencies!" -ForegroundColor Red
    Write-Host "Please check your internet connection and npm configuration." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "[SUCCESS] All base dependencies installed successfully!" -ForegroundColor Green
Pause-Step

# Step 5: Install additional packages
Show-Step -Title "Installing Additional Packages" -Description "Installing additional libraries for routing, HTTP requests, data fetching, and form handling."
Pause-Step

Write-Host "Installing the following packages:" -ForegroundColor Cyan
Write-Host "  - react-router-dom: Client-side routing" -ForegroundColor White
Write-Host "  - axios: HTTP client for API requests" -ForegroundColor White
Write-Host "  - @tanstack/react-query: Data fetching and caching" -ForegroundColor White
Write-Host "  - react-hook-form: Form state management and validation" -ForegroundColor White
Write-Host ""
Write-Host "Executing: npm install react-router-dom axios @tanstack/react-query react-hook-form" -ForegroundColor Cyan
Write-Host "Installing packages..." -ForegroundColor Gray
Write-Host ""
npm install react-router-dom axios "@tanstack/react-query" react-hook-form

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "[ERROR] Failed to install additional packages!" -ForegroundColor Red
    Write-Host "Please check your internet connection and try again." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "[SUCCESS] All additional packages installed successfully!" -ForegroundColor Green
Pause-Step

# Step 6: Create folder structure
Show-Step -Title "Creating Project Folder Structure" -Description "Setting up an organized directory structure for components, hooks, pages, and utilities following React best practices."
Pause-Step

Write-Host "Creating directory structure..." -ForegroundColor Cyan
Write-Host ""

$folders = @(
    "src/components/common",
    "src/components/examples",
    "src/hooks",
    "src/context",
    "src/services",
    "src/utils",
    "src/pages"
)

foreach ($folder in $folders) {
    New-Item -Path $folder -ItemType Directory -Force | Out-Null
    Write-Host "  [CREATED] $folder" -ForegroundColor Green
}

Write-Host ""
Write-Host "[SUCCESS] Directory structure created successfully!" -ForegroundColor Green

Pause-Step

# Step 7: Create custom hooks
Show-Step -Title "Creating Custom React Hooks" -Description "Generating reusable custom hooks for data fetching, local storage management, and input debouncing."
Pause-Step

Write-Host "Creating custom hook files..." -ForegroundColor Cyan
Write-Host ""

$useFetchContent = @'
import { useState, useEffect } from 'react';

export function useFetch(url) {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const fetchData = async () => {
      try {
        setLoading(true);
        const response = await fetch(url);
        if (!response.ok) {
          throw new Error(`HTTP error! status: ${response.status}`);
        }
        const result = await response.json();
        setData(result);
        setError(null);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    };

    if (url) {
      fetchData();
    }
  }, [url]);

  return { data, loading, error };
}
'@

Set-Content -Path "src/hooks/useFetch.js" -Value $useFetchContent
Write-Host "  [CREATED] src/hooks/useFetch.js - Custom hook for API data fetching" -ForegroundColor Green

$useLocalStorageContent = @'
import { useState, useEffect } from 'react';

export function useLocalStorage(key, initialValue) {
  const [value, setValue] = useState(() => {
    try {
      const stored = localStorage.getItem(key);
      return stored ? JSON.parse(stored) : initialValue;
    } catch (error) {
      console.error('Error reading from localStorage:', error);
      return initialValue;
    }
  });

  useEffect(() => {
    try {
      localStorage.setItem(key, JSON.stringify(value));
    } catch (error) {
      console.error('Error writing to localStorage:', error);
    }
  }, [key, value]);

  return [value, setValue];
}
'@

Set-Content -Path "src/hooks/useLocalStorage.js" -Value $useLocalStorageContent
Write-Host "  [CREATED] src/hooks/useLocalStorage.js - Custom hook for persistent state" -ForegroundColor Green

$useDebounceContent = @'
import { useState, useEffect } from 'react';

export function useDebounce(value, delay) {
  const [debouncedValue, setDebouncedValue] = useState(value);

  useEffect(() => {
    const timer = setTimeout(() => {
      setDebouncedValue(value);
    }, delay);

    return () => clearTimeout(timer);
  }, [value, delay]);

  return debouncedValue;
}
'@

Set-Content -Path "src/hooks/useDebounce.js" -Value $useDebounceContent
Write-Host "  [CREATED] src/hooks/useDebounce.js - Custom hook for debouncing values" -ForegroundColor Green

Write-Host ""
Write-Host "[SUCCESS] Custom hooks created successfully!" -ForegroundColor Green

Pause-Step

# Step 8: Create Context Provider
Show-Step -Title "Creating Context Provider" -Description "Setting up React Context for global state management. This will handle theme switching across the application."
Pause-Step

Write-Host "Creating context provider..." -ForegroundColor Cyan
Write-Host ""

$themeContextContent = @'
import { createContext, useContext, useState } from 'react';

const ThemeContext = createContext();

export function ThemeProvider({ children }) {
  const [theme, setTheme] = useState('light');

  const toggleTheme = () => {
    setTheme(prevTheme => prevTheme === 'light' ? 'dark' : 'light');
  };

  const value = {
    theme,
    toggleTheme
  };

  return (
    <ThemeContext.Provider value={value}>
      {children}
    </ThemeContext.Provider>
  );
}

export function useTheme() {
  const context = useContext(ThemeContext);
  if (!context) {
    throw new Error('useTheme must be used within a ThemeProvider');
  }
  return context;
}
'@

Set-Content -Path "src/context/ThemeContext.jsx" -Value $themeContextContent
Write-Host "  [CREATED] src/context/ThemeContext.jsx - Theme context provider" -ForegroundColor Green

Write-Host ""
Write-Host "[SUCCESS] Context provider created successfully!" -ForegroundColor Green

Pause-Step

# Step 9: Create API Service
Show-Step -Title "Creating API Service" -Description "Configuring Axios HTTP client with request/response interceptors for centralized API communication."
Pause-Step

Write-Host "Creating API service configuration..." -ForegroundColor Cyan
Write-Host ""

$apiServiceContent = @'
import axios from 'axios';

const api = axios.create({
  baseURL: 'https://jsonplaceholder.typicode.com',
  timeout: 5000,
  headers: {
    'Content-Type': 'application/json'
  }
});

// Request interceptor
api.interceptors.request.use(
  (config) => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  (error) => {
    return Promise.reject(error);
  }
);

// Response interceptor
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      // Handle unauthorized
      localStorage.removeItem('token');
    }
    return Promise.reject(error);
  }
);

export default api;
'@

Set-Content -Path "src/services/api.js" -Value $apiServiceContent
Write-Host "  [CREATED] src/services/api.js - Axios instance with interceptors" -ForegroundColor Green

Write-Host ""
Write-Host "[SUCCESS] API service configured successfully!" -ForegroundColor Green

Pause-Step

# Step 10: Create Example Components
Show-Step -Title "Creating Example Components" -Description "Generating React components that demonstrate various patterns including state management, forms, API calls, and theming."
Pause-Step

Write-Host "Creating component files..." -ForegroundColor Cyan
Write-Host ""

# Counter Component
$counterContent = @'
import { useState } from 'react';
import './Counter.css';

function Counter() {
  const [count, setCount] = useState(0);

  return (
    <div className="counter-container">
      <h2>Counter Example (useState)</h2>
      <div className="counter-display">
        <p className="count-value">{count}</p>
      </div>
      <div className="counter-buttons">
        <button onClick={() => setCount(count - 1)}>-</button>
        <button onClick={() => setCount(0)}>Reset</button>
        <button onClick={() => setCount(count + 1)}>+</button>
      </div>
    </div>
  );
}

export default Counter;
'@

Set-Content -Path "src/components/examples/Counter.jsx" -Value $counterContent
Write-Host "Created: src/components/examples/Counter.jsx" -ForegroundColor Green

$counterCss = @'
.counter-container {
  padding: 20px;
  border: 2px solid #ccc;
  border-radius: 8px;
  margin: 20px 0;
  text-align: center;
}

.counter-display {
  margin: 20px 0;
}

.count-value {
  font-size: 3rem;
  font-weight: bold;
  color: #646cff;
}

.counter-buttons {
  display: flex;
  gap: 10px;
  justify-content: center;
}

.counter-buttons button {
  padding: 10px 20px;
  font-size: 1.2rem;
  min-width: 80px;
}
'@

Set-Content -Path "src/components/examples/Counter.css" -Value $counterCss
Write-Host "Created: src/components/examples/Counter.css" -ForegroundColor Green

# Users List Component
$usersListContent = @'
import { useFetch } from '../../hooks/useFetch';
import './UsersList.css';

function UsersList() {
  const { data: users, loading, error } = useFetch('https://jsonplaceholder.typicode.com/users');

  if (loading) {
    return <div className="loading">Loading users...</div>;
  }

  if (error) {
    return <div className="error">Error: {error}</div>;
  }

  return (
    <div className="users-container">
      <h2>Users List (useFetch Hook)</h2>
      <ul className="users-list">
        {users?.map(user => (
          <li key={user.id} className="user-item">
            <strong>{user.name}</strong>
            <span>{user.email}</span>
          </li>
        ))}
      </ul>
    </div>
  );
}

export default UsersList;
'@

Set-Content -Path "src/components/examples/UsersList.jsx" -Value $usersListContent
Write-Host "Created: src/components/examples/UsersList.jsx" -ForegroundColor Green

$usersListCss = @'
.users-container {
  padding: 20px;
  border: 2px solid #ccc;
  border-radius: 8px;
  margin: 20px 0;
}

.loading, .error {
  text-align: center;
  padding: 20px;
  font-size: 1.2rem;
}

.error {
  color: #ff4444;
}

.users-list {
  list-style: none;
  padding: 0;
}

.user-item {
  display: flex;
  justify-content: space-between;
  padding: 10px;
  border-bottom: 1px solid #eee;
}

.user-item:hover {
  background-color: #f5f5f5;
}
'@

Set-Content -Path "src/components/examples/UsersList.css" -Value $usersListCss
Write-Host "Created: src/components/examples/UsersList.css" -ForegroundColor Green

# Form Component
$formContent = @'
import { useForm } from 'react-hook-form';
import './FormExample.css';

function FormExample() {
  const { register, handleSubmit, formState: { errors }, reset } = useForm();

  const onSubmit = (data) => {
    console.log('Form submitted:', data);
    alert(`Welcome ${data.name}! Check the console for full data.`);
    reset();
  };

  return (
    <div className="form-container">
      <h2>Form Example (React Hook Form)</h2>
      <form onSubmit={handleSubmit(onSubmit)} className="example-form">
        <div className="form-group">
          <label>Name:</label>
          <input
            {...register('name', {
              required: 'Name is required',
              minLength: {
                value: 2,
                message: 'Name must be at least 2 characters'
              }
            })}
            placeholder="Enter your name"
          />
          {errors.name && <span className="error-message">{errors.name.message}</span>}
        </div>

        <div className="form-group">
          <label>Email:</label>
          <input
            {...register('email', {
              required: 'Email is required',
              pattern: {
                value: /^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$/i,
                message: 'Invalid email address'
              }
            })}
            placeholder="Enter your email"
          />
          {errors.email && <span className="error-message">{errors.email.message}</span>}
        </div>

        <div className="form-group">
          <label>Age:</label>
          <input
            type="number"
            {...register('age', {
              required: 'Age is required',
              min: {
                value: 18,
                message: 'Must be at least 18 years old'
              }
            })}
            placeholder="Enter your age"
          />
          {errors.age && <span className="error-message">{errors.age.message}</span>}
        </div>

        <button type="submit" className="submit-button">Submit</button>
      </form>
    </div>
  );
}

export default FormExample;
'@

Set-Content -Path "src/components/examples/FormExample.jsx" -Value $formContent
Write-Host "Created: src/components/examples/FormExample.jsx" -ForegroundColor Green

$formCss = @'
.form-container {
  padding: 20px;
  border: 2px solid #ccc;
  border-radius: 8px;
  margin: 20px 0;
}

.example-form {
  max-width: 400px;
  margin: 0 auto;
}

.form-group {
  margin-bottom: 15px;
}

.form-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.form-group input {
  width: 100%;
  padding: 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 1rem;
}

.error-message {
  color: #ff4444;
  font-size: 0.875rem;
  display: block;
  margin-top: 5px;
}

.submit-button {
  width: 100%;
  padding: 10px;
  font-size: 1rem;
  margin-top: 10px;
}
'@

Set-Content -Path "src/components/examples/FormExample.css" -Value $formCss
Write-Host "Created: src/components/examples/FormExample.css" -ForegroundColor Green

# Theme Toggle Component
$themeToggleContent = @'
import { useTheme } from '../../context/ThemeContext';
import './ThemeToggle.css';

function ThemeToggle() {
  const { theme, toggleTheme } = useTheme();

  return (
    <div className="theme-toggle-container">
      <h2>Theme Toggle (useContext)</h2>
      <div className="theme-info">
        <p>Current theme: <strong>{theme}</strong></p>
        <button onClick={toggleTheme} className="theme-button">
          Switch to {theme === 'light' ? 'Dark' : 'Light'} Mode
        </button>
      </div>
    </div>
  );
}

export default ThemeToggle;
'@

Set-Content -Path "src/components/examples/ThemeToggle.jsx" -Value $themeToggleContent
Write-Host "Created: src/components/examples/ThemeToggle.jsx" -ForegroundColor Green

$themeToggleCss = @'
.theme-toggle-container {
  padding: 20px;
  border: 2px solid #ccc;
  border-radius: 8px;
  margin: 20px 0;
  text-align: center;
}

.theme-info {
  margin-top: 15px;
}

.theme-button {
  margin-top: 10px;
  padding: 10px 20px;
  font-size: 1rem;
}
'@

Set-Content -Path "src/components/examples/ThemeToggle.css" -Value $themeToggleCss
Write-Host "Created: src/components/examples/ThemeToggle.css" -ForegroundColor Green

# Search Input Component
$searchContent = @'
import { useState, useEffect } from 'react';
import { useDebounce } from '../../hooks/useDebounce';
import './SearchInput.css';

function SearchInput() {
  const [searchTerm, setSearchTerm] = useState('');
  const [searchHistory, setSearchHistory] = useState([]);
  const debouncedSearchTerm = useDebounce(searchTerm, 500);

  useEffect(() => {
    if (debouncedSearchTerm) {
      console.log('Searching for:', debouncedSearchTerm);
      setSearchHistory(prev => [...prev, debouncedSearchTerm]);
    }
  }, [debouncedSearchTerm]);

  return (
    <div className="search-container">
      <h2>Search with Debounce (useDebounce Hook)</h2>
      <input
        type="text"
        value={searchTerm}
        onChange={(e) => setSearchTerm(e.target.value)}
        placeholder="Type to search..."
        className="search-input"
      />
      <p className="search-info">
        Debounced value: <strong>{debouncedSearchTerm || 'None'}</strong>
      </p>
      {searchHistory.length > 0 && (
        <div className="search-history">
          <h3>Search History:</h3>
          <ul>
            {searchHistory.map((term, index) => (
              <li key={index}>{term}</li>
            ))}
          </ul>
        </div>
      )}
    </div>
  );
}

export default SearchInput;
'@

Set-Content -Path "src/components/examples/SearchInput.jsx" -Value $searchContent
Write-Host "Created: src/components/examples/SearchInput.jsx" -ForegroundColor Green

$searchCss = @'
.search-container {
  padding: 20px;
  border: 2px solid #ccc;
  border-radius: 8px;
  margin: 20px 0;
}

.search-input {
  width: 100%;
  padding: 10px;
  font-size: 1rem;
  border: 1px solid #ccc;
  border-radius: 4px;
  margin: 10px 0;
}

.search-info {
  margin: 10px 0;
  color: #666;
}

.search-history {
  margin-top: 20px;
}

.search-history h3 {
  font-size: 1rem;
  margin-bottom: 10px;
}

.search-history ul {
  list-style: none;
  padding: 0;
}

.search-history li {
  padding: 5px;
  background-color: #f5f5f5;
  margin: 5px 0;
  border-radius: 4px;
}
'@

Set-Content -Path "src/components/examples/SearchInput.css" -Value $searchCss
Write-Host "Created: src/components/examples/SearchInput.css" -ForegroundColor Green

Pause-Step

# Step 11: Create Pages
Show-Step -Title "Creating Page Components" -Description "Creating Home and About pages..."
Pause-Step

$homeContent = @'
import Counter from '../components/examples/Counter';
import UsersList from '../components/examples/UsersList';
import FormExample from '../components/examples/FormExample';
import ThemeToggle from '../components/examples/ThemeToggle';
import SearchInput from '../components/examples/SearchInput';
import './Home.css';

function Home() {
  return (
    <div className="home-page">
      <h1>React Guide Examples</h1>
      <p className="subtitle">Interactive examples from the React Guide</p>
      
      <div className="examples-grid">
        <Counter />
        <ThemeToggle />
        <SearchInput />
        <FormExample />
        <UsersList />
      </div>
    </div>
  );
}

export default Home;
'@

Set-Content -Path "src/pages/Home.jsx" -Value $homeContent
Write-Host "Created: src/pages/Home.jsx" -ForegroundColor Green

$homeCss = @'
.home-page {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}

.home-page h1 {
  text-align: center;
  color: #646cff;
  margin-bottom: 10px;
}

.subtitle {
  text-align: center;
  color: #666;
  margin-bottom: 30px;
}

.examples-grid {
  display: grid;
  gap: 20px;
}

@media (min-width: 768px) {
  .examples-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}
'@

Set-Content -Path "src/pages/Home.css" -Value $homeCss
Write-Host "Created: src/pages/Home.css" -ForegroundColor Green

$aboutContent = @'
import './About.css';

function About() {
  return (
    <div className="about-page">
      <h1>About This Project</h1>
      <div className="about-content">
        <p>
          This project was created to demonstrate various React concepts and patterns
          from the React Guide.
        </p>
        
        <h2>What Included:</h2>
        <ul>
          <li><strong>useState:</strong> State management with Counter example</li>
          <li><strong>useEffect:</strong> Side effects with data fetching</li>
          <li><strong>useContext:</strong> Global state with Theme toggle</li>
          <li><strong>Custom Hooks:</strong> useFetch, useDebounce, useLocalStorage</li>
          <li><strong>React Hook Form:</strong> Form validation and handling</li>
          <li><strong>React Router:</strong> Client-side routing</li>
          <li><strong>Axios:</strong> API service configuration</li>
        </ul>

        <h2>Technologies:</h2>
        <ul>
          <li>React 18</li>
          <li>Vite</li>
          <li>React Router DOM</li>
          <li>React Hook Form</li>
          <li>Axios</li>
        </ul>

        <h2>Learn More:</h2>
        <p>
          Check out the REACT_GUIDE.md file for comprehensive documentation
          and more examples.
        </p>
      </div>
    </div>
  );
}

export default About;
'@

Set-Content -Path "src/pages/About.jsx" -Value $aboutContent
Write-Host "Created: src/pages/About.jsx" -ForegroundColor Green

$aboutCss = @'
.about-page {
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
}

.about-page h1 {
  text-align: center;
  color: #646cff;
  margin-bottom: 30px;
}

.about-content {
  line-height: 1.6;
}

.about-content h2 {
  margin-top: 30px;
  color: #333;
}

.about-content ul {
  margin: 15px 0;
}

.about-content li {
  margin: 10px 0;
}

.about-content code {
  background-color: #f5f5f5;
  padding: 2px 6px;
  border-radius: 3px;
  font-family: monospace;
}
'@

Set-Content -Path "src/pages/About.css" -Value $aboutCss
Write-Host "Created: src/pages/About.css" -ForegroundColor Green

Pause-Step

# Step 12: Update App.jsx
Show-Step -Title "Updating Main App Component" -Description "Setting up React Router and Theme Provider..."
Pause-Step

$appContent = @'
import { BrowserRouter as Router, Routes, Route, Link } from 'react-router-dom';
import { ThemeProvider, useTheme } from './context/ThemeContext';
import Home from './pages/Home';
import About from './pages/About';
import './App.css';

function AppContent() {
  const { theme } = useTheme();

  return (
    <div className={`app ${theme}`}>
      <nav className="navbar">
        <div className="nav-container">
          <h1 className="nav-logo">React Guide</h1>
          <ul className="nav-menu">
            <li><Link to="/">Home</Link></li>
            <li><Link to="/about">About</Link></li>
          </ul>
        </div>
      </nav>

      <main className="main-content">
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/about" element={<About />} />
        </Routes>
      </main>

      <footer className="footer">
        <p>React Guide Project - Built with Vite and React</p>
      </footer>
    </div>
  );
}

function App() {
  return (
    <Router>
      <ThemeProvider>
        <AppContent />
      </ThemeProvider>
    </Router>
  );
}

export default App;
'@

Set-Content -Path "src/App.jsx" -Value $appContent
Write-Host "Updated: src/App.jsx" -ForegroundColor Green

Pause-Step

# Step 13: Update App.css
Show-Step -Title "Updating App Styles" -Description "Adding theme support and navigation styles..."
Pause-Step

$appCss = @'
.app {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  transition: background-color 0.3s, color 0.3s;
}

.app.light {
  background-color: #ffffff;
  color: #213547;
}

.app.dark {
  background-color: #242424;
  color: rgba(255, 255, 255, 0.87);
}

.navbar {
  background-color: #646cff;
  padding: 1rem 0;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.nav-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.nav-logo {
  color: white;
  margin: 0;
  font-size: 1.5rem;
}

.nav-menu {
  display: flex;
  list-style: none;
  gap: 2rem;
  margin: 0;
  padding: 0;
}

.nav-menu a {
  color: white;
  text-decoration: none;
  font-weight: 500;
  transition: opacity 0.3s;
}

.nav-menu a:hover {
  opacity: 0.8;
}

.main-content {
  flex: 1;
  padding: 20px;
}

.footer {
  background-color: #f5f5f5;
  padding: 20px;
  text-align: center;
  margin-top: 40px;
}

.app.dark .footer {
  background-color: #1a1a1a;
}

button {
  border-radius: 8px;
  border: 1px solid transparent;
  padding: 0.6em 1.2em;
  font-size: 1em;
  font-weight: 500;
  font-family: inherit;
  background-color: #646cff;
  color: white;
  cursor: pointer;
  transition: border-color 0.25s, background-color 0.25s;
}

button:hover {
  border-color: #646cff;
  background-color: #535bf2;
}

button:focus,
button:focus-visible {
  outline: 4px auto -webkit-focus-ring-color;
}

.app.dark button {
  background-color: #535bf2;
}

.app.dark button:hover {
  background-color: #646cff;
}
'@

Set-Content -Path "src/App.css" -Value $appCss
Write-Host "Updated: src/App.css" -ForegroundColor Green

Pause-Step

# Step 14: Update index.css
Show-Step -Title "Updating Global Styles" -Description "Setting up base styles and CSS reset..."
Pause-Step

$indexCss = @'
:root {
  font-family: Inter, system-ui, Avenir, Helvetica, Arial, sans-serif;
  line-height: 1.5;
  font-weight: 400;

  color-scheme: light dark;
  color: rgba(255, 255, 255, 0.87);
  background-color: #242424;

  font-synthesis: none;
  text-rendering: optimizeLegibility;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  padding: 0;
  min-width: 320px;
  min-height: 100vh;
}

h1 {
  font-size: 2.5em;
  line-height: 1.1;
}

h2 {
  font-size: 1.8em;
  margin-top: 0;
}

a {
  font-weight: 500;
  color: #646cff;
  text-decoration: inherit;
}

a:hover {
  color: #535bf2;
}

code {
  font-family: monospace;
  background-color: #f5f5f5;
  padding: 2px 6px;
  border-radius: 3px;
}

@media (prefers-color-scheme: light) {
  :root {
    color: #213547;
    background-color: #ffffff;
  }
  a:hover {
    color: #747bff;
  }
}
'@

Set-Content -Path "src/index.css" -Value $indexCss
Write-Host "Updated: src/index.css" -ForegroundColor Green

Pause-Step

# Step 15: Create README
Show-Step -Title "Creating Project README" -Description "Adding documentation for the project..."
Pause-Step

$readmeContent = @'
# React Guide Project

This project demonstrates various React concepts and patterns from the comprehensive React Guide.

## Quick Start

Install dependencies:
```bash
npm install
```

Run development server:
```bash
npm run dev
```

Build for production:
```bash
npm run build
```

## What is Included

### Custom Hooks
- useFetch: Simplified data fetching with loading and error states
- useLocalStorage: Persistent state management with localStorage
- useDebounce: Debounced values for search inputs

### Context API
- ThemeContext: Global theme management

### Examples
1. Counter - useState hook demonstration
2. Users List - Data fetching with custom useFetch hook
3. Form - React Hook Form with validation
4. Theme Toggle - useContext for global state
5. Search Input - Debouncing with custom hook

### Routing
- React Router DOM with navigation
- Multiple pages

### API Integration
- Axios setup with interceptors
- JSONPlaceholder for example API calls

## Technologies

- React 18
- Vite
- React Router DOM
- React Hook Form
- Axios
- React Query

## Learn More

Check out the REACT_GUIDE.md file in the project root for comprehensive React documentation.

## License

MIT
'@

Set-Content -Path "README.md" -Value $readmeContent
Write-Host "Created: README.md" -ForegroundColor Green

Pause-Step

# Step 16: Final summary
Show-Step -Title "Setup Complete!" -Description "All files have been created successfully!"

Write-Host ""
Write-Host "Your React project includes:" -ForegroundColor Cyan
Write-Host "  - Vite and React setup" -ForegroundColor White
Write-Host "  - React Router for navigation" -ForegroundColor White
Write-Host "  - Custom hooks" -ForegroundColor White
Write-Host "  - Theme context provider" -ForegroundColor White
Write-Host "  - Example components" -ForegroundColor White
Write-Host "  - API service with Axios" -ForegroundColor White
Write-Host "  - Styled pages and components" -ForegroundColor White
Write-Host "  - Complete documentation" -ForegroundColor White
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Start the development server: npm run dev" -ForegroundColor White
Write-Host "  2. Open your browser" -ForegroundColor White
Write-Host "  3. Explore the examples" -ForegroundColor White
Write-Host "  4. Check REACT_GUIDE.md for documentation" -ForegroundColor White

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "To start the development server:" -ForegroundColor Cyan
Write-Host "  cd $projectName" -ForegroundColor White
Write-Host "  npm run dev" -ForegroundColor White
Write-Host ""
Write-Host "The app will be available at: http://localhost:5173" -ForegroundColor Yellow
Write-Host ""
