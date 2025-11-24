# Terroir App Database Schema

## Table of Contents
- [Diagrams](#diagrams)
  - [Entity Relationship Diagrams](#entity-relationship-diagrams)
  - [Sequence Diagrams](#sequence-diagrams)
- [Authentication & Authorization](#authentication--authorization)
- [Enums](#enums)
- [Core Supabase Tables](#core-supabase-tables)
- [Relationship Tables](#relationship-tables)
- [Functions](#functions)
- [Verification Tests](#verification-tests)

## Diagrams

### Entity Relationship Diagrams

```mermaid
erDiagram
    USERS ||--o{ PROFILES : has
    PROFILES ||--o{ USER_FAVORITES : creates
    PROFILES ||--o{ TASTING_NOTES : creates
    PROFILES ||--o{ VISITS : records
    
    REGIONS ||--|{ SUB_REGIONS : contains
    SUB_REGIONS ||--|{ VILLAGES : contains
    VILLAGES ||--|{ CLIMATS : contains
    CLIMATS ||--o{ VINEYARD_PARCELS : subdivided_into
    
    CLIMATS }|--|| APPELLATION_LEVELS : classified_as
    CLIMATS ||--o{ CLIMAT_SOIL_PROFILES : has
    CLIMATS ||--o{ CLIMAT_PRODUCERS : owned_by
    
    PRODUCERS ||--o{ CLIMAT_PRODUCERS : owns
    PRODUCERS ||--o{ WINES : produces
    
    WINES ||--o{ TASTING_NOTES : has
    WINES }|--|| WINE_TYPES : categorized_as
    WINES }|--|| CLIMATS : from
    
    VINEYARD_PARCELS ||--o{ VISITS : located_at
    
    USERS {
        uuid id PK
        string email
        timestamp created_at
        boolean is_anonymous
    }
    
    PROFILES {
        uuid id PK
        uuid user_id FK
        string username
        string full_name
        string avatar_url
        string bio
        timestamp created_at
        timestamp updated_at
    }
    
    REGIONS {
        uuid id PK
        string name
        string description
        geometry geom
        json metadata
        timestamp created_at
    }
    
    SUB_REGIONS {
        uuid id PK
        uuid region_id FK
        string name
        string description
        geometry geom
        json metadata
        timestamp created_at
    }
    
    VILLAGES {
        uuid id PK
        uuid sub_region_id FK
        string name
        string description
        geometry geom
        json metadata
        timestamp created_at
    }
    
    CLIMATS {
        uuid id PK
        uuid village_id FK
        uuid appellation_level_id FK
        string name
        string description
        geometry geom
        float elevation
        float slope_gradient
        json metadata
        timestamp created_at
    }
    
    APPELLATION_LEVELS {
        uuid id PK
        string name
        string description
        int rank
        timestamp created_at
    }
    
    CLIMAT_SOIL_PROFILES {
        uuid id PK
        uuid climat_id FK
        string soil_type
        string composition
        text description
        json properties
        timestamp created_at
    }
    
    PRODUCERS {
        uuid id PK
        string name
        string description
        string website
        string founded_year
        json contact_info
        timestamp created_at
    }
    
    CLIMAT_PRODUCERS {
        uuid id PK
        uuid climat_id FK
        uuid producer_id FK
        float area_owned
        timestamp created_at
    }
    
    VINEYARD_PARCELS {
        uuid id PK
        uuid climat_id FK
        uuid producer_id FK
        string name
        geometry geom
        json metadata
        timestamp created_at
    }
    
    WINES {
        uuid id PK
        uuid producer_id FK
        uuid climat_id FK
        uuid wine_type_id FK
        string name
        string vintage
        text description
        json metadata
        timestamp created_at
    }
    
    WINE_TYPES {
        uuid id PK
        string name
        string description
        timestamp created_at
    }
    
    TASTING_NOTES {
        uuid id PK
        uuid user_id FK
        uuid wine_id FK
        int rating
        text notes
        json flavor_profile
        timestamp tasting_date
        timestamp created_at
    }
    
    USER_FAVORITES {
        uuid id PK
        uuid user_id FK
        string item_type
        uuid item_id
        timestamp created_at
    }
    
    VISITS {
        uuid id PK
        uuid user_id FK
        uuid vineyard_parcel_id FK
        timestamp visit_date
        text notes
        json photos
        timestamp created_at
    }
```

### Sequence Diagrams

#### Authentication Flow

```mermaid
sequenceDiagram
    participant User
    participant App
    participant Supabase Auth
    participant Database
    
    User->>App: Open App
    App->>Supabase Auth: Check session
    
    alt Existing session
        Supabase Auth->>App: Return user data
        App->>Database: Query user profile
        Database->>App: Return profile data
        App->>User: Show authenticated UI
    else No session
        Supabase Auth->>App: No valid session
        App->>User: Show login/signup UI
        User->>App: Enter credentials
        App->>Supabase Auth: Sign in/up request
        Supabase Auth->>App: Return JWT
        App->>Database: Create/fetch profile
        Database->>App: Return profile data
        App->>User: Show authenticated UI
    end
```

#### Map Data Access Flow

```mermaid
sequenceDiagram
    participant User
    participant App
    participant Database
    
    User->>App: Open Map View
    App->>Database: Query region data
    Database->>App: Return region boundaries
    App->>User: Display region map
    
    User->>App: Zoom in/select region
    App->>Database: Query sub-regions/villages
    Database->>App: Return detailed data
    App->>User: Update map view
    
    User->>App: Select climat
    App->>Database: Query climat details
    App->>Database: Query soil profile
    App->>Database: Query producer ownership
    Database->>App: Return combined data
    App->>User: Display climat details
```

## Authentication & Authorization

Terroir uses Supabase Auth for user authentication and Row Level Security (RLS) policies to control data access. The app implements:

1. Email/password authentication
2. Social login (Google, Apple)
3. JWT-based session management
4. Role-based access control via RLS policies

### RLS Policy Strategy

- Public data (regions, villages, climats, etc.) is readable by all users (authenticated and anonymous)
- User-specific data (profiles, tasting notes, favorites) is only accessible by the owning user
- Admin-only operations are restricted to users with admin role

## Enums

```sql
-- Wine Types
CREATE TYPE wine_type AS ENUM (
  'red',
  'white',
  'rose',
  'sparkling'
);

-- Appellation Levels
CREATE TYPE appellation_level AS ENUM (
  'grand_cru',
  'premier_cru',
  'village',
  'regional'
);

-- Soil Types
CREATE TYPE soil_type AS ENUM (
  'limestone',
  'clay',
  'marl',
  'gravel',
  'sand',
  'mixed'
);

-- User Roles
CREATE TYPE user_role AS ENUM (
  'user',
  'moderator',
  'admin'
);

-- Favorite Item Types
CREATE TYPE favorite_item_type AS ENUM (
  'climat',
  'producer',
  'wine',
  'village'
);
```

## Core Supabase Tables

### Profiles

The profiles table extends the Supabase Auth users table with application-specific user data.

#### Notes
- Created automatically when a user signs up
- Contains user preferences and profile information
- Linked to auth.users via user_id foreign key

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| user_id | uuid | Foreign key to auth.users |
| username | text | Unique username for the user |
| full_name | text | User's full name |
| avatar_url | text | URL to user's profile picture |
| bio | text | User's biography |
| preferences | jsonb | User preferences as JSON |
| role | user_role | User's role in the system |
| created_at | timestamptz | When the profile was created |
| updated_at | timestamptz | When the profile was last updated |

#### RLS Policies

```sql
-- Everyone can view profiles
CREATE POLICY "Profiles are viewable by everyone"
ON profiles FOR SELECT
USING (true);

-- Users can update only their own profile
CREATE POLICY "Users can update their own profile"
ON profiles FOR UPDATE
USING (auth.uid() = user_id);
```

### Regions

Top-level geographical divisions of Burgundy.

#### Notes
- Contains geospatial data for map rendering
- Publicly readable by all users
- Only editable by admins

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| name | text | Name of the region |
| description | text | Description of the region |
| geom | geometry(MultiPolygon) | Geographic boundary |
| metadata | jsonb | Additional region data |
| created_at | timestamptz | When the record was created |
| updated_at | timestamptz | When the record was last updated |

#### RLS Policies

```sql
-- Everyone can view regions
CREATE POLICY "Regions are viewable by everyone"
ON regions FOR SELECT
USING (true);

-- Only admins can modify regions
CREATE POLICY "Only admins can modify regions"
ON regions FOR INSERT UPDATE DELETE
USING (
  EXISTS (
    SELECT 1 FROM profiles
    WHERE profiles.user_id = auth.uid()
    AND profiles.role = 'admin'
  )
);
```

### Sub-Regions

Subdivisions within regions (e.g., Côte de Nuits, Côte de Beaune).

#### Notes
- Contains geospatial data for map rendering
- Linked to parent region
- Publicly readable by all users

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| region_id | uuid | Foreign key to regions |
| name | text | Name of the sub-region |
| description | text | Description of the sub-region |
| geom | geometry(MultiPolygon) | Geographic boundary |
| metadata | jsonb | Additional data |
| created_at | timestamptz | When the record was created |
| updated_at | timestamptz | When the record was last updated |

### Villages

Wine-producing villages within sub-regions.

#### Notes
- Contains geospatial data for map rendering
- Linked to parent sub-region
- Publicly readable by all users

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| sub_region_id | uuid | Foreign key to sub_regions |
| name | text | Name of the village |
| description | text | Description and history |
| geom | geometry(MultiPolygon) | Geographic boundary |
| metadata | jsonb | Additional data |
| created_at | timestamptz | When the record was created |
| updated_at | timestamptz | When the record was last updated |

### Climats

Named vineyard plots within villages.

#### Notes
- Core entity for the app
- Contains detailed geospatial and terroir data
- Linked to parent village and appellation level

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| village_id | uuid | Foreign key to villages |
| appellation_level_id | uuid | Foreign key to appellation_levels |
| name | text | Name of the climat |
| description | text | Description and history |
| geom | geometry(MultiPolygon) | Geographic boundary |
| elevation | float | Average elevation in meters |
| slope_gradient | float | Average slope gradient |
| aspect | text | Predominant slope direction |
| metadata | jsonb | Additional data |
| created_at | timestamptz | When the record was created |
| updated_at | timestamptz | When the record was last updated |

### Appellation Levels

Classification levels for climats (Grand Cru, Premier Cru, etc.).

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| name | appellation_level | Enum value of the level |
| description | text | Description of the level |
| rank | integer | Numeric rank (lower is higher status) |
| created_at | timestamptz | When the record was created |

### Climat Soil Profiles

Detailed soil information for climats.

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| climat_id | uuid | Foreign key to climats |
| soil_type | soil_type | Primary soil type |
| composition | text | Soil composition details |
| description | text | Detailed description |
| properties | jsonb | Additional soil properties |
| created_at | timestamptz | When the record was created |

### Producers

Wine producers/domaines in Burgundy.

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| name | text | Name of the producer |
| description | text | Description and history |
| website | text | Producer's website |
| founded_year | text | Year founded |
| contact_info | jsonb | Contact information |
| created_at | timestamptz | When the record was created |
| updated_at | timestamptz | When the record was last updated |

### Wines

Specific wines produced by domaines from specific climats.

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| producer_id | uuid | Foreign key to producers |
| climat_id | uuid | Foreign key to climats |
| wine_type_id | uuid | Foreign key to wine_types |
| name | text | Name of the wine |
| vintage | text | Vintage year |
| description | text | Description of the wine |
| metadata | jsonb | Additional wine data |
| created_at | timestamptz | When the record was created |

### Tasting Notes

User-generated tasting notes for wines.

#### Notes
- Created by users
- Contains personal ratings and tasting experiences
- Only viewable by the creating user

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| user_id | uuid | Foreign key to profiles |
| wine_id | uuid | Foreign key to wines |
| rating | integer | User rating (1-5) |
| notes | text | Tasting notes |
| flavor_profile | jsonb | Structured flavor profile |
| tasting_date | timestamptz | When the wine was tasted |
| created_at | timestamptz | When the record was created |
| updated_at | timestamptz | When the record was last updated |

#### RLS Policies

```sql
-- Users can view only their own tasting notes
CREATE POLICY "Users can view their own tasting notes"
ON tasting_notes FOR SELECT
USING (auth.uid() = user_id);

-- Users can create their own tasting notes
CREATE POLICY "Users can create their own tasting notes"
ON tasting_notes FOR INSERT
WITH CHECK (auth.uid() = user_id);

-- Users can update only their own tasting notes
CREATE POLICY "Users can update their own tasting notes"
ON tasting_notes FOR UPDATE
USING (auth.uid() = user_id);

-- Users can delete only their own tasting notes
CREATE POLICY "Users can delete their own tasting notes"
ON tasting_notes FOR DELETE
USING (auth.uid() = user_id);
```

### Visits

Records of user visits to specific vineyard parcels.

#### Notes
- Created by users when they visit vineyards
- Contains visit date, notes, and photos
- Only viewable by the creating user

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| user_id | uuid | Foreign key to profiles |
| vineyard_parcel_id | uuid | Foreign key to vineyard_parcels |
| visit_date | timestamptz | When the visit occurred |
| notes | text | User notes about the visit |
| photos | jsonb | Array of photo URLs |
| created_at | timestamptz | When the record was created |
| updated_at | timestamptz | When the record was last updated |

## Relationship Tables

### Climat Producers

Many-to-many relationship between climats and producers (ownership).

#### Notes
- Tracks which producers own parcels in which climats
- Includes the area owned by each producer

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| climat_id | uuid | Foreign key to climats |
| producer_id | uuid | Foreign key to producers |
| area_owned | float | Area owned in hectares |
| created_at | timestamptz | When the record was created |

### Vineyard Parcels

Specific parcels within climats owned by producers.

#### Notes
- More granular than climats
- Contains precise geospatial boundaries
- Used for tracking user visits

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| climat_id | uuid | Foreign key to climats |
| producer_id | uuid | Foreign key to producers |
| name | text | Parcel name or identifier |
| geom | geometry(MultiPolygon) | Geographic boundary |
| metadata | jsonb | Additional parcel data |
| created_at | timestamptz | When the record was created |

### User Favorites

User-saved favorite items (climats, producers, wines, etc.).

#### Notes
- Polymorphic relationship to different entity types
- Only viewable by the creating user

#### Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| id | uuid | Primary key |
| user_id | uuid | Foreign key to profiles |
| item_type | favorite_item_type | Type of favorited item |
| item_id | uuid | ID of the favorited item |
| created_at | timestamptz | When the record was created |

#### RLS Policies

```sql
-- Users can view only their own favorites
CREATE POLICY "Users can view their own favorites"
ON user_favorites FOR SELECT
USING (auth.uid() = user_id);

-- Users can create their own favorites
CREATE POLICY "Users can create their own favorites"
ON user_favorites FOR INSERT
WITH CHECK (auth.uid() = user_id);

-- Users can delete only their own favorites
CREATE POLICY "Users can delete their own favorites"
ON user_favorites FOR DELETE
USING (auth.uid() = user_id);
```

## Functions

### Get Climat Details

```sql
CREATE OR REPLACE FUNCTION get_climat_details(climat_id UUID)
RETURNS TABLE (
  climat_name TEXT,
  village_name TEXT,
  appellation_level appellation_level,
  description TEXT,
  elevation FLOAT,
  slope_gradient FLOAT,
  soil_profiles JSONB,
  producers JSONB
) LANGUAGE plpgsql AS $$
BEGIN
  RETURN QUERY
  SELECT
    c.name AS climat_name,
    v.name AS village_name,
    al.name AS appellation_level,
    c.description,
    c.elevation,
    c.slope_gradient,
    (
      SELECT jsonb_agg(jsonb_build_object(
        'soil_type', cs.soil_type,
        'composition', cs.composition,
        'description', cs.description
      ))
      FROM climat_soil_profiles cs
      WHERE cs.climat_id = c.id
    ) AS soil_profiles,
    (
      SELECT jsonb_agg(jsonb_build_object(
        'producer_id', p.id,
        'producer_name', p.name,
        'area_owned', cp.area_owned
      ))
      FROM climat_producers cp
      JOIN producers p ON cp.producer_id = p.id
      WHERE cp.climat_id = c.id
    ) AS producers
  FROM climats c
  JOIN villages v ON c.village_id = v.id
  JOIN appellation_levels al ON c.appellation_level_id = al.id
  WHERE c.id = climat_id;
END;
$$;
```

### Get Wines By Climat

```sql
CREATE OR REPLACE FUNCTION get_wines_by_climat(climat_id UUID)
RETURNS TABLE (
  wine_id UUID,
  wine_name TEXT,
  producer_name TEXT,
  wine_type wine_type,
  vintage TEXT,
  description TEXT
) LANGUAGE plpgsql AS $$
BEGIN
  RETURN QUERY
  SELECT
    w.id AS wine_id,
    w.name AS wine_name,
    p.name AS producer_name,
    wt.name AS wine_type,
    w.vintage,
    w.description
  FROM wines w
  JOIN producers p ON w.producer_id = p.id
  JOIN wine_types wt ON w.wine_type_id = wt.id
  WHERE w.climat_id = climat_id;
END;
$$;
```

### Get User Tasting History

```sql
CREATE OR REPLACE FUNCTION get_user_tasting_history(user_id UUID)
RETURNS TABLE (
  tasting_id UUID,
  wine_name TEXT,
  producer_name TEXT,
  climat_name TEXT,
  rating INTEGER,
  tasting_date TIMESTAMPTZ,
  notes TEXT
) LANGUAGE plpgsql AS $$
BEGIN
  RETURN QUERY
  SELECT
    tn.id AS tasting_id,
    w.name AS wine_name,
    p.name AS producer_name,
    c.name AS climat_name,
    tn.rating,
    tn.tasting_date,
    tn.notes
  FROM tasting_notes tn
  JOIN wines w ON tn.wine_id = w.id
  JOIN producers p ON w.producer_id = p.id
  JOIN climats c ON w.climat_id = c.id
  WHERE tn.user_id = user_id
  ORDER BY tn.tasting_date DESC;
END;
$$;
```

### Search Climats

```sql
CREATE OR REPLACE FUNCTION search_climats(search_term TEXT)
RETURNS TABLE (
  climat_id UUID,
  climat_name TEXT,
  village_name TEXT,
  appellation_level appellation_level,
  producer_count INTEGER
) LANGUAGE plpgsql AS $$
BEGIN
  RETURN QUERY
  SELECT
    c.id AS climat_id,
    c.name AS climat_name,
    v.name AS village_name,
    al.name AS appellation_level,
    COUNT(DISTINCT cp.producer_id) AS producer_count
  FROM climats c
  JOIN villages v ON c.village_id = v.id
  JOIN appellation_levels al ON c.appellation_level_id = al.id
  LEFT JOIN climat_producers cp ON c.id = cp.climat_id
  WHERE 
    c.name ILIKE '%' || search_term || '%' OR
    v.name ILIKE '%' || search_term || '%'
  GROUP BY c.id, c.name, v.name, al.name
  ORDER BY 
    CASE WHEN c.name ILIKE search_term || '%' THEN 0
         WHEN c.name ILIKE '%' || search_term || '%' THEN 1
         ELSE 2
    END,
    c.name;
END;
$$;
```

## Verification Tests

### RLS Policy Tests

```sql
-- Test that users can only see their own tasting notes
BEGIN;
SET LOCAL ROLE authenticated;
SELECT set_config('request.jwt.claims', '{"sub": "user-1-id", "role": "authenticated"}', true);

-- Should return rows
SELECT * FROM tasting_notes WHERE user_id = 'user-1-id';

-- Should return empty result
SELECT * FROM tasting_notes WHERE user_id = 'user-2-id';
ROLLBACK;

-- Test that public data is accessible to anonymous users
BEGIN;
SET LOCAL ROLE anon;

-- Should return rows
SELECT * FROM regions;
SELECT * FROM climats;
SELECT * FROM producers;

-- Should return empty result
SELECT * FROM profiles;
SELECT * FROM tasting_notes;
ROLLBACK;
```

### Function Tests

```sql
-- Test get_climat_details function
SELECT * FROM get_climat_details('climat-1-id');

-- Test get_wines_by_climat function
SELECT * FROM get_wines_by_climat('climat-1-id');

-- Test get_user_tasting_history function
SELECT * FROM get_user_tasting_history('user-1-id');

-- Test search_climats function
SELECT * FROM search_climats('vosne');
```

### Data Integrity Tests

```sql
-- Test that all climats have valid village references
SELECT c.id, c.name
FROM climats c
LEFT JOIN villages v ON c.village_id = v.id
WHERE v.id IS NULL;

-- Test that all wines have valid climat and producer references
SELECT w.id, w.name
FROM wines w
LEFT JOIN climats c ON w.climat_id = c.id
LEFT JOIN producers p ON w.producer_id = p.id
WHERE c.id IS NULL OR p.id IS NULL;

-- Test that all tasting notes have valid user and wine references
SELECT tn.id
FROM tasting_notes tn
LEFT JOIN profiles pr ON tn.user_id = pr.user_id
LEFT JOIN wines w ON tn.wine_id = w.id
WHERE pr.id IS NULL OR w.id IS NULL;
```
