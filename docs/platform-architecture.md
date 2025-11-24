# Terroir App Platform Architecture

## Overview

The Terroir app is a Flutter-based mobile application designed for wine enthusiasts to explore Burgundy's vineyards with detailed maps and community features. It integrates educational tools and social aspects for both casual and serious wine lovers.

### Frontend Application

The frontend of Terroir is built using Flutter, a cross-platform UI toolkit that allows us to develop natively compiled applications for mobile, web, and desktop from a single codebase.

**Key Components:**
- **UI Layer**: Material Design components with custom theming to create a cohesive and intuitive user experience
- **State Management**: Using Riverpod for reactive and testable state management
- **Navigation**: GoRouter for declarative routing with deep linking support
- **API Integration**: Dio HTTP client for RESTful API calls to Supabase
- **Local Storage**: Hive for efficient local data persistence
- **Geospatial Visualization**: MapLibre for interactive vineyard maps
- **Internationalization**: Flutter's i18n support for multiple languages

### Database Layer (Supabase)

Supabase provides a PostgreSQL database with RESTful and real-time APIs, authentication, and storage services.

**Key Components:**
- **Authentication**: Supabase Auth with JWT tokens and Row Level Security
- **Database**: PostgreSQL with PostGIS extension for geospatial data
- **Storage**: Supabase Storage for images and media files
- **Real-time**: Supabase Realtime for live updates
- **Edge Functions**: Serverless functions for complex operations

## Architecture Flow

### Sequence Diagram

```mermaid
sequenceDiagram
    participant User
    participant App
    participant Auth
    participant API
    participant Database
    
    User->>App: Open Application
    App->>Auth: Check Authentication
    
    alt Not Authenticated
        Auth->>App: Redirect to Login
        User->>App: Login Credentials
        App->>Auth: Authenticate
        Auth->>App: JWT Token
    else Already Authenticated
        Auth->>App: Validate Token
    end
    
    User->>App: Browse Regions/Villages
    App->>API: Request Data
    API->>Database: Query with RLS
    Database->>API: Return Filtered Data
    API->>App: Display Data
    
    User->>App: View Climat Details
    App->>API: get_climat_details(climat_id)
    API->>Database: Execute Function
    Database->>API: Return Climat Data
    API->>App: Display Climat Details
    
    User->>App: Add Tasting Note
    App->>API: Create Tasting Note
    API->>Database: Insert with RLS
    Database->>API: Confirmation
    API->>App: Update UI
    
    User->>App: Add to Favorites
    App->>API: Create Favorite
    API->>Database: Insert with RLS
    Database->>API: Confirmation
    API->>App: Update UI
```

### Component Architecture

```mermaid
graph TD
    subgraph "Frontend Application"
        UI[UI Components]
        State[State Management]
        Router[Navigation Router]
        API_Client[API Client]
        LocalDB[Local Storage]
        Maps[Map Visualization]
    end
    
    subgraph "Supabase Backend"
        Auth[Authentication]
        REST[REST API]
        Realtime[Realtime API]
        Storage[File Storage]
        Functions[Edge Functions]
        
        subgraph "PostgreSQL Database"
            Tables[Core Tables]
            RLS[Row Level Security]
            PostGIS[Geospatial Extension]
            DBFunctions[Database Functions]
        end
    end
    
    UI --> State
    State --> API_Client
    UI --> Router
    UI --> Maps
    API_Client --> REST
    API_Client --> Realtime
    API_Client --> Auth
    API_Client --> Storage
    API_Client --> Functions
    
    REST --> Tables
    Realtime --> Tables
    Functions --> Tables
    
    Tables --> RLS
    Tables --> PostGIS
    Tables --> DBFunctions
```

## Patterns

### Data Flow Patterns

1. **Repository Pattern**
   - Abstract data sources behind interfaces
   - Separate data access logic from business logic
   - Example: `ClimatRepository`, `WineRepository`, `TastingNoteRepository`

2. **CQRS (Command Query Responsibility Segregation)**
   - Separate read and write operations
   - Optimize queries for specific use cases
   - Example: Using database functions for complex read operations

3. **Event Sourcing**
   - Track changes to application state as a sequence of events
   - Use Supabase Realtime to propagate changes
   - Example: Real-time updates for tasting notes and favorites

### Design Patterns

1. **Provider Pattern**
   - Dependency injection for services and repositories
   - Centralized state management with Riverpod
   - Example: `ClimatProvider`, `AuthProvider`

2. **Builder Pattern**
   - Construct complex objects step by step
   - Used for creating filter queries and search parameters
   - Example: `SearchQueryBuilder`, `FilterBuilder`

3. **Observer Pattern**
   - React to state changes throughout the application
   - Implemented via Riverpod's state notifiers
   - Example: Listening to authentication state changes

4. **Factory Pattern**
   - Create objects without specifying exact class
   - Used for creating model instances from API responses
   - Example: `ModelFactory` for creating domain models from JSON

### When to Use Each Pattern

| Pattern | Use Case | Example in Terroir |
|---------|----------|-------------------|
| Repository | When you need to abstract data sources | `ClimatRepository` for accessing climat data regardless of source (API or local) |
| CQRS | For complex read operations with specific requirements | Using `get_climat_details()` function for detailed climat information |
| Event Sourcing | For real-time collaborative features | Real-time updates for tasting notes and comments |
| Provider | For dependency injection and state management | Providing authentication state throughout the app |
| Builder | For constructing complex objects with many parameters | Building search queries with multiple filters |
| Observer | For reactive UI updates based on state changes | Updating UI when favorite status changes |
| Factory | For creating domain objects from external data | Creating model objects from Supabase API responses |

## Development Guidelines

### Frontend Development

1. **State Management**
   - Use Riverpod for state management
   - Keep state immutable
   - Separate UI state from domain state

2. **UI Components**
   - Follow atomic design principles (atoms, molecules, organisms)
   - Create reusable widgets
   - Implement responsive layouts for different screen sizes

3. **Testing**
   - Write unit tests for business logic
   - Write widget tests for UI components
   - Use integration tests for critical user flows

4. **Performance**
   - Minimize widget rebuilds
   - Use lazy loading for lists
   - Implement efficient caching strategies

### Database Development

1. **Schema Design**
   - Follow normalization principles
   - Use appropriate data types
   - Define constraints to maintain data integrity

2. **Security**
   - Implement Row Level Security (RLS) policies
   - Never expose sensitive data
   - Use parameterized queries to prevent SQL injection

3. **Functions**
   - Create reusable database functions for complex queries
   - Set appropriate security context (SECURITY DEFINER vs INVOKER)
   - Document function parameters and return values

4. **Performance**
   - Create appropriate indexes
   - Optimize queries for performance
   - Use explain analyze to identify bottlenecks

5. **Migrations**
   - Make migrations idempotent
   - Include rollback procedures
   - Test migrations in development before applying to production
