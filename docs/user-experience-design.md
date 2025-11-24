# Terroir App User Experience Design

## Target Audience

The Terroir app is designed for high-end clientele with the following characteristics:

- Wine connoisseurs and enthusiasts passionate about Burgundy wines
- Country club members who spend 3-4 nights a week at upscale wine bars
- Affluent individuals who take 8-10 vacations per year, many wine-themed
- Users who appreciate sophisticated design, attention to detail, and premium experiences

## Design Philosophy

Our design philosophy centers around five core principles:

1. **Sophistication & Exclusivity** - Create an experience that feels like a private wine club
2. **Immersive Storytelling** - Showcase the rich history and terroir of Burgundy vineyards
3. **Sensory Experience** - Evoke the taste, aroma, and visual beauty of fine wines
4. **Crafted Details** - Implement subtle animations and transitions that feel handcrafted
5. **Understated Luxury** - Provide a refined, not flashy, experience like a well-aged Burgundy

## Visual Language

### Typography

| Element | Font | Weight | Size | Notes |
|---------|------|--------|------|-------|
| Headings | Playfair Display | 300, 400 | 28-36px | Elegant serif font with increased letter spacing (1.2) |
| Subheadings | Playfair Display | 300 | 20-24px | Lighter weight for sophistication |
| Body Text | Montserrat | 300, 400 | 14-16px | Clean sans-serif for readability |
| Captions | Montserrat | 300 | 12px | Light weight for elegance |
| Buttons | Montserrat | 500 | 16px | Medium weight for clarity |

### Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| Burgundy Red | #8E2D2D | Primary color, buttons, key elements |
| Deep Burgundy | #6A1B1B | Button states, accents |
| Vineyard Green | #4A6741 | Secondary color, success states |
| Golden Grape | #E6C17D | Accent color, highlights |
| Deep Purple | #4A2545 | Depth elements, shadows |
| Bottle Green | #2C3E2D | Secondary elements |
| Cork Brown | #A67B5B | Tertiary accents |
| Aged Paper | #E8E1D9 | Background variations |
| Off-White | #F8F7F4 | Primary background |
| Pure White | #FFFFFF | Cards, form fields |
| Dark Text | #1D1D1D | Primary text |
| Medium Text | #6C6C6C | Secondary text |
| Light Text | #9E9E9E | Tertiary text |

### Imagery

- **Full-screen photography** of Burgundy vineyards, preferably at golden hour
- Images should convey the **seasonality** of vineyards (spring buds, summer foliage, autumn harvest)
- Close-up details of **soil, grapes, and wine** to emphasize terroir
- Subtle film grain texture overlay (5-10% opacity) to evoke vintage wine labels
- Image treatments should include gentle vignetting and warm color grading

### UI Components

#### Buttons

- Primary: Burgundy background with subtle gradient, 8px radius, 50px height
- Secondary: Transparent with Burgundy border, 8px radius, 50px height
- Text buttons: Burgundy text with no background, subtle hover effect
- All buttons should have subtle hover and press animations

#### Form Fields

- Frosted glass effect for containers (10px blur, 15% white background)
- Subtle white borders (1.5px, 20% opacity)
- Elegant focus states with animated underlines
- Custom wine-themed icons for field types

#### Cards & Containers

- Frosted glass effect for premium content
- Subtle shadows (y-offset: 4px, blur: 20px, 10% opacity)
- Rounded corners (12-20px radius)
- Optional thin border (1px, 10% white)

## Interaction Design

### Animations & Transitions

| Element | Animation | Timing | Easing |
|---------|-----------|--------|--------|
| Page Transitions | Fade + Slide | 400ms | easeOutCubic |
| Button Press | Scale + Color shift | 200ms | easeInOut |
| Form Field Focus | Underline expansion | 250ms | easeOut |
| Content Appearance | Staggered fade | 600ms | easeOutQuint |
| Scrolling | Parallax effects | Responsive | Linear |

### Gestures

- Smooth swipe transitions between onboarding pages
- Subtle haptic feedback on important interactions
- Pull-to-refresh with wine-themed animation
- Double-tap to favorite

### Micro-interactions

- Button ripples should feel like wine being poured
- Loading indicators inspired by wine swirling in glass
- Success animations with subtle vineyard motifs
- Form validation with elegant error states

## Screen-Specific Guidelines

### Onboarding Experience

- Full-screen vineyard imagery with parallax effect
- Gradient overlays to ensure text readability
- Elegant typography with ample whitespace
- Custom page indicators with wine motifs
- Sophisticated call-to-action buttons

### Authentication Screens

- Split-screen design with imagery and form
- Frosted glass effect for form containers
- Refined social login buttons
- Subtle vineyard iconography
- Elegant error handling

### Main Navigation

- Clean, unobtrusive bottom navigation bar with frosted glass effect
- Subtle transitions between sections (400ms, easeOutCubic)
- Clear visual hierarchy with wine-themed iconography
- Consistent placement of key actions
- Active state indicated by burgundy accent (#8E2D2D)
- Inactive state in muted gray with 60% opacity
- Haptic feedback on tab changes
- Optional labels with Montserrat font (12px, 300 weight)

## Accessibility Considerations

While maintaining the premium aesthetic, ensure:

- Sufficient color contrast for text readability
- Touch targets of at least 44×44 points
- Support for text scaling
- Voice-over compatibility
- Appropriate alt text for images

## Implementation Notes

- Use Hero animations for smooth transitions between related elements
- Implement custom scroll physics for a more refined feel
- Optimize images for fast loading while maintaining quality
- Use custom painters for unique UI elements
- Consider subtle sound design for key interactions (optional)

## Main App Functionality Design

### Global Patterns

#### Shared Elements

- Consistent use of frosted glass effects across all main views
- Unified typography system following established hierarchy
- Wine-themed micro-interactions and feedback patterns
- Standardized card designs with subtle shadows and borders

#### Navigation Patterns

- Smooth transitions between all main sections
- Gesture-based navigation with haptic feedback
- Consistent back navigation with custom animation
- Context-aware header treatments

### Map View (Primary Experience)

The map view serves as the heart of the Terroir app, offering an immersive exploration of Burgundy's vineyards.

#### Visual Design

- **Map Styling**
  - Custom map theme using wine-inspired colors
  - Vineyard boundaries highlighted with golden accents (#E6C17D)
  - Classification indicators: Grand Cru (deep burgundy), Premier Cru (lighter burgundy)
  - Terrain visualization with subtle elevation shading

#### Interactive Elements

- **Vineyard Selection**
  - Frosted glass information cards (10px blur, 15% white background)
  - Elegant transitions on vineyard focus (400ms, easeOutCubic)
  - Haptic feedback on boundary crossing
  - Custom markers with classification-based styling

#### Information Display

- **Vineyard Details**
  - Playfair Display for vineyard names (28px, 300 weight)
  - Rich typography hierarchy for appellation details
  - Frosted glass overlay for content (80% background opacity)
  - Premium imagery with subtle vignetting

### List View (Vineyard Browser)

The list view provides a sophisticated browsing experience for exploring Burgundy's wine hierarchy.

#### Layout Design

- **Grid/List Views**
  - Smooth toggle transition (300ms, easeInOut)
  - Premium card design with subtle shadows
  - Custom scroll physics for refined interaction
  - Animated sorting and filtering controls

#### Visual Elements

- **Content Cards**
  - Frosted glass effect (background: rgba(255,255,255,0.15))
  - Elegant typography with wine-themed accents
  - Sophisticated dividers with vineyard motifs
  - Premium imagery integration

### Search Experience

The search interface embodies sophistication while providing powerful vineyard discovery.

#### Interface Design

- **Search Bar**
  - Frosted glass effect with subtle border
  - Animated focus states
  - Premium filter chips with wine motifs
  - Rich results preview with imagery

#### Interaction Design

- **Results Display**
  - Smooth transitions between results (250ms)
  - Sophisticated empty states with vineyard imagery
  - Premium loading animations
  - Haptic feedback on selection

### Profile Page

The profile page reflects the premium nature of the Terroir experience, incorporating our established design patterns.

#### Visual Hierarchy

- Playfair Display for user name and major headings (28px, 300 weight)
- Montserrat for statistics and activity data (14-16px, 300-400 weight)
- Color palette following main theme with burgundy accents
- Consistent use of frosted glass effects from form field guidelines

#### Visual Design

- **Layout**
  - Full-screen vineyard backdrop with parallax
  - Frosted glass profile card
  - Animated statistics with wine-themed visualization
  - Premium activity timeline

#### Interactive Elements

- **User Actions**
  - Smooth preference transitions
  - Elegant settings controls
  - Custom animations for content sections
  - Sophisticated data presentation

## Implementation Guidelines

### Shared Component Library

- Create reusable frosted glass container widget
- Implement consistent card design system
- Develop wine-themed animation presets
- Build custom navigation components

### Design Token System

- Establish single source of truth for colors
- Define consistent spacing and sizing units
- Create animation duration constants
- Maintain typography scale

### Phase 1: Foundation

- Implement global theme system
- Set up typography with Playfair Display and Montserrat
- Apply consistent color scheme
- Establish basic animations

### Phase 2: Core Features

- Enhance map view with custom styling
- Refine list view with premium interactions
- Upgrade search with sophisticated filtering
- Redesign profile with frosted glass effects

### Phase 3: Polish

- Add custom animations
- Implement haptic feedback
- Create wine-themed micro-interactions
- Optimize performance

## Success Metrics

- User engagement with map features
- Time spent exploring vineyards
- Interaction smoothness
- App store ratings
- User feedback on premium feel

## Design Evolution

This document serves as a living reference. As we gather user feedback and analytics, we should:

- Refine interactions based on user behavior
- A/B test key conversion points
- Continuously improve the premium feel
- Add seasonal design updates to keep the experience fresh
