# Fast-Food Restaurant Frontend

Interactive Vue.js web application for visualizing and interacting with the Fast-Food Restaurant database system.

## Features

- **Split-Screen Layout**: Action Panel (left) and Visualization Panel (right)
- **POS-Style Ticket Creation**: Create orders with real-time transaction visualization
- **Business Intelligence Queries**: Execute and visualize Q1-Q5 queries
- **Interactive ERD**: Database schema visualization with vis.js network graph
- **SQL Log Display**: Real-time SQL statement tracking
- **Analytics Dashboard**: Revenue and profit charts with Chart.js

## Prerequisites

- Node.js 18+
- Backend API running on port 3001
- Modern browser (Chrome, Firefox, Safari, Edge)

## Installation

1. Install dependencies:
```bash
cd frontend
npm install
```

## Running the Application

### Development mode:
```bash
npm run dev
```

The app will start on `http://localhost:5173`

### Production build:
```bash
npm run build
npm run preview
```

## Project Structure

```
frontend/
├── src/
│   ├── components/
│   │   ├── ActionPanel/
│   │   │   ├── CreateTicket.vue      # POS ticket creation form
│   │   │   ├── QueryRunner.vue       # Q1-Q5 query executor
│   │   │   └── TableBrowser.vue      # Browse database tables
│   │   └── VisualizationPanel/
│   │       ├── ERDVisualization.vue  # Interactive ERD with vis.js
│   │       ├── SQLLog.vue            # SQL statement display
│   │       └── AnalyticsDashboard.vue # Revenue/profit charts
│   ├── App.vue                       # Main split-screen layout
│   ├── api.js                        # API client (Axios)
│   ├── main.js                       # Vue app entry
│   └── style.css                     # Global styles
├── index.html
├── package.json
├── vite.config.js
└── README.md
```

## Usage

### Creating a Ticket

1. Switch to **"Create Ticket"** tab
2. Select store and customer (optional)
3. Add menu items with quantities
4. Select payment method (cash or card type)
5. Click **"Create Ticket"**
6. Watch the right panel show:
   - SQL log with BEGIN/INSERT/COMMIT
   - ERD highlighting affected tables
   - Transaction status

### Running Queries

1. Switch to **"Run Queries"** tab
2. Click any query button (Q1-Q5)
3. View results in a table
4. For Q4: automatically switches to Analytics view with line chart

### Browsing Data

1. Switch to **"Browse Data"** tab
2. Select any table from dropdown
3. View paginated data with column info
4. PK/FK indicators on columns

### ERD Visualization

1. Switch to **"ERD View"** in right panel
2. View interactive database schema
3. Tables color-coded by type (lookup, entity, transaction)
4. Row counts shown per table
5. Hover/click nodes for interaction
6. Auto-highlights when tickets created

### SQL Log

1. Switch to **"SQL Log"** in right panel
2. View all executed SQL statements
3. Color-coded by statement type
4. Shows complete transactions (BEGIN...COMMIT)

### Analytics Dashboard

1. Switch to **"Analytics"** in right panel
2. Run Query Q4 to populate
3. View dual-line chart (revenue vs profit)
4. See summary cards with totals

## API Configuration

The frontend communicates with the backend API at `http://localhost:3001`.

To change the API URL, set the environment variable:
```bash
VITE_API_URL=http://your-api-url
```

## Technologies

- **Vue 3**: Progressive JavaScript framework
- **Vite**: Fast build tool and dev server
- **Axios**: HTTP client for API calls
- **vis-network**: Interactive network visualization for ERD
- **Chart.js + vue-chartjs**: Data visualization charts
- **CSS3**: Modern styling with CSS variables

## Browser Support

- Chrome/Edge 90+
- Firefox 88+
- Safari 14+

## Development

### Hot Module Replacement (HMR)

Vite provides instant HMR during development. Changes to Vue components, CSS, and JavaScript will update immediately without full page reload.

### Component Structure

Each component is self-contained with:
- Template (HTML structure)
- Script setup (Composition API)
- Scoped styles (component-specific CSS)

### State Management

- Component-level state using Vue 3 Composition API
- Props for parent-child communication
- Events for child-parent communication
- No Vuex/Pinia needed for this application

## Troubleshooting

**Issue**: Backend connection error  
**Solution**: Ensure backend is running on port 3001

**Issue**: ERD not displaying  
**Solution**: Check browser console for vis-network errors

**Issue**: Charts not rendering  
**Solution**: Run Query Q4 first to populate data

**Issue**: Blank screen after build  
**Solution**: Check that backend CORS allows the production URL

## Performance

- Component lazy loading where applicable
- Efficient re-rendering with Vue 3 reactivity
- Debounced API calls for table browsing
- Canvas-based charts for smooth animations

## Future Enhancements

- WebSocket support for real-time updates
- Query result export (CSV, Excel)
- Custom query builder
- Dark mode toggle
- Multi-language support

