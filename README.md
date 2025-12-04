# React Project Setup Script

An interactive PowerShell script that automates the setup of a complete React application with modern tooling and best practices.

## Features

This script creates a production-ready React project with:

- **Vite** - Fast build tool with Hot Module Replacement (HMR)
- **React Router** - Client-side routing and navigation
- **Axios** - HTTP client for API requests
- **TanStack Query** - Powerful data fetching and caching library
- **React Hook Form** - Performant form validation
- **Custom React Hooks** - Reusable logic for common patterns
- **Context API** - Global state management setup
- **Organized Structure** - Best-practice folder organization
- **Example Components** - Sample components and pages to get started

## Prerequisites

- **Node.js** (v14 or higher recommended)
- **npm** (comes with Node.js)
- **Windows PowerShell** (v5.1 or higher)

The script will verify these prerequisites before proceeding.

## Installation

1. Clone or download this repository
2. Navigate to the project directory
3. Run the setup script:

```powershell
.\setup-react.ps1
```

## Usage

The script runs interactively with step-by-step prompts:

1. **Enter Project Name** - Specify your project name (default: `my-react-app`)
2. **Prerequisites Check** - Verifies Node.js and npm installation
3. **Project Creation** - Initializes React project with Vite
4. **Dependencies Installation** - Installs base and additional packages
5. **Folder Structure** - Creates organized directory structure
6. **Custom Hooks** - Generates reusable custom hooks
7. **Context Setup** - Creates Context API implementation
8. **Components** - Adds example components
9. **Services & Utils** - Sets up API services and utilities
10. **Pages & Routing** - Creates example pages and routing configuration

Each step requires pressing Enter to continue, allowing you to follow along and understand what's being created.

## Project Structure

After running the script, your project will have the following structure:

```
my-react-app/
├── src/
│   ├── components/
│   │   ├── common/          # Reusable UI components
│   │   └── examples/        # Example components
│   ├── hooks/               # Custom React hooks
│   │   ├── useFetch.js
│   │   ├── useLocalStorage.js
│   │   └── useDebounce.js
│   ├── context/             # Context API setup
│   ├── services/            # API services
│   ├── utils/               # Utility functions
│   ├── pages/               # Page components
│   ├── App.jsx              # Main app component
│   └── main.jsx             # Entry point
├── public/                  # Static assets
├── package.json
├── vite.config.js
└── index.html
```

## Running the Project

After setup completes, navigate to your project directory and run:

```powershell
# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

## Installed Packages

### Core Dependencies
- `react` - React library
- `react-dom` - React DOM rendering
- `react-router-dom` - Routing library
- `axios` - HTTP client
- `@tanstack/react-query` - Data fetching and state management
- `react-hook-form` - Form handling

### Dev Dependencies
- `vite` - Build tool
- `@vitejs/plugin-react` - Vite React plugin
- Various development tools

## Custom Hooks Included

- **useFetch** - Simplified data fetching with loading and error states
- **useLocalStorage** - Persistent state management with localStorage
- **useDebounce** - Debounce values for search inputs and API calls

## Troubleshooting

### Node.js Not Found
Install Node.js from [nodejs.org](https://nodejs.org)

### Permission Errors
Run PowerShell as Administrator or adjust execution policy:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Project Already Exists
The script will prompt you to delete the existing directory or choose a different name.

### Installation Fails
- Check your internet connection
- Verify npm is properly configured
- Try clearing npm cache: `npm cache clean --force`

## What's Next?

After setup, you can:

1. Explore the example components in `src/components/examples/`
2. Review the custom hooks in `src/hooks/`
3. Check out the routing setup in `src/App.jsx`
4. Start building your own components and pages
5. Configure API endpoints in `src/services/`

## License

This setup script is provided as-is for educational and development purposes.

## Contributing

Feel free to modify and extend this script for your specific needs.

---

**Happy Coding! 🚀**
