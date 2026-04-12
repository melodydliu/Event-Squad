# BloomCrew Design System

Reference this file when building new views, components, or features.

## Fonts

- **Display** (`font-display`): DM Serif Display — ONLY for page-level h1 titles and the navbar brand "BloomCrew"
- **Body** (`font-body`): DM Sans — everything else (card titles, section headings, user names, data, labels, buttons)
- Loaded via Google Fonts in `app/views/layouts/application.html.erb`
- CSS auto-applies `font-display` to `h1` tags only. Do NOT add `font-display` to h2, h3, card titles, user names, or any data-display text.

## Typography Scale

All sizes are the same on desktop and mobile. No responsive font-size breakpoints.
Inputs/selects/textareas must stay >= 16px to prevent Safari iOS auto-zoom.

| Role | Size | Tailwind Class |
|------|------|----------------|
| Page title (h1) | 30px | `font-display text-3xl font-semibold text-stone-900` |
| Navbar brand | 20px | `font-display text-xl font-semibold text-sage-800 tracking-tight` |
| Section heading (h2) | 18px | `text-lg font-semibold text-stone-900` |
| Card title | 18px | `text-lg font-semibold text-stone-900` |
| User display name | 20px | `text-xl font-semibold text-stone-900` |
| Body content, data values | 16px | `text-base text-stone-700` |
| Form inputs / selects / textareas | 16px | Set globally in CSS (`1rem`) — do NOT override with `text-sm` |
| Card description (preview) | 16px | `text-base text-stone-500` |
| Form labels | 14px | `block text-sm text-stone-600 mb-1` |
| Nav links, inline buttons | 14px | `text-sm` |
| Card metadata row | 14px | `text-sm text-stone-400` |
| Timestamps, secondary info | 12px | `text-xs text-stone-400` |
| Uppercase section labels | 12px | `text-xs text-stone-400 uppercase tracking-wide` |
| Status badges | 12px | `text-xs font-medium px-2 py-0.5 rounded-full` |

## Colors

### Brand (Sage)
```
sage-50:  #f6f7f4    sage-100: #e8ebe3    sage-200: #d3d9c8
sage-500: #7a8b6a    sage-600: #5f7050    sage-700: #4a5940
sage-800: #3b4733    sage-900: #2d3627
```

### Neutrals
- **Background**: `bg-cream` (#faf9f6)
- **Primary text**: `text-stone-900`
- **Body text**: `text-stone-700`
- **Secondary text**: `text-stone-500` / `text-stone-600`
- **Muted text**: `text-stone-400`
- **Borders**: `border-stone-200`

### Status Colors
| Status | Background | Text |
|--------|------------|------|
| Open / Accepted | `bg-sage-100` | `text-sage-800` |
| Filled | `bg-blue-100` | `text-blue-800` |
| In Progress / Pending | `bg-yellow-100` | `text-yellow-800` |
| Completed / Withdrawn | `bg-stone-100` | `text-stone-600` |
| Cancelled / Rejected | `bg-red-100` | `text-red-800` |
| Error background | `bg-red-50` | `text-red-800` / `text-red-700` |

## Buttons

All buttons must be at least 44px tall (Apple's recommended touch target).
- `input[type="submit"]` and `button[type="submit"]` get `height: 2.75rem` (44px) from CSS to match inputs exactly.
- `text-sm` (20px line-height) + `py-3` (24px padding) = 44px for link-styled buttons.
- `text-base` (24px line-height) + `py-2.5` (20px padding) = 44px for full-width auth buttons.
- When buttons sit inline with inputs, use `items-center` on the flex container.

### Primary (sage)
```erb
class: "bg-sage-700 text-white px-5 py-3 rounded-md hover:bg-sage-800 cursor-pointer text-sm font-medium transition-colors"
```

### Primary full-width (auth pages)
```erb
class: "w-full bg-sage-700 text-white py-2.5 rounded-md hover:bg-sage-800 cursor-pointer text-base font-medium transition-colors"
```

### Secondary (outline)
```erb
class: "border border-stone-300 text-stone-700 px-5 py-3 rounded-md hover:bg-stone-50 text-sm font-medium transition-colors"
```

### Secondary (sage outline)
```erb
class: "border border-sage-300 text-sage-700 py-3 rounded-md hover:bg-sage-50 cursor-pointer text-sm font-medium transition-colors"
```

### Inline action buttons
```erb
<%# Accept/positive %>
class: "text-sm font-medium text-sage-700 border border-sage-200 px-4 py-3 rounded-md hover:bg-sage-50 transition-colors"

<%# Reject/negative %>
class: "text-sm font-medium text-red-600 border border-red-200 px-4 py-3 rounded-md hover:bg-red-50 transition-colors"
```

### Danger text button
```erb
class: "text-sm text-red-600 hover:text-red-700 px-4 py-3 transition-colors"
```

### Navbar buttons
```erb
<%# Primary nav CTA %>
class: "bg-sage-700 text-white px-4 py-3 rounded-md hover:bg-sage-800 text-sm font-medium transition-colors"
```

## Form Patterns

### Field structure
```erb
<div>
  <%= form.label :field_name, "Label", class: "block text-sm text-stone-600 mb-1" %>
  <%= form.text_field :field_name, class: "w-full" %>
</div>
```

- All inputs get `class: "w-full"` — font size, height, padding, borders are handled globally in CSS
- Do NOT add `text-sm` or other font-size classes to inputs — they inherit 16px from CSS
- Textareas: add `rows: N` as needed
- Selects with blanks: `{ include_blank: "Select..." }`

### Form spacing
- Simple forms (login, reset password): `space-y-5`
- Complex forms (job posting, profile edit): `space-y-8` with `space-y-4` inside sections

### Section heading (within forms)
```erb
<h2 class="text-lg font-semibold text-stone-900 border-b border-stone-200 pb-2">Section Title</h2>
```

### Error display
```erb
<div class="bg-red-50 border border-red-200 rounded-md p-4">
  <p class="text-red-800 text-sm font-medium"><%= pluralize(@model.errors.count, "error") %> prevented saving:</p>
  <ul class="mt-2 text-red-700 text-sm list-disc list-inside">
    <% @model.errors.full_messages.each do |message| %>
      <li><%= message %></li>
    <% end %>
  </ul>
</div>
```

### File input
```erb
class: "text-sm text-stone-500 file:mr-3 file:py-1.5 file:px-3 file:rounded-md file:border file:border-stone-200 file:text-sm file:font-medium file:text-stone-600 file:bg-white hover:file:bg-stone-50 file:cursor-pointer file:transition-colors"
```

### Checkbox
```erb
<label class="flex items-center gap-2 text-sm text-stone-600 cursor-pointer">
  <%= form.check_box :field, class: "rounded border-stone-300 text-sage-600" %>
  Label text
</label>
```

## Layout

- Page wrapper: `<main class="max-w-4xl mx-auto px-6 py-10">`
- Narrow content (auth pages): `max-w-sm mx-auto py-12`
- Standard content (profile, show pages): `max-w-xl mx-auto` or `max-w-2xl mx-auto`
- Full content (dashboard, index pages): uses the `max-w-4xl` from main

## Cards

```erb
<div class="bg-white border border-stone-200 rounded-md p-5 hover:border-stone-300 transition-colors">
  <%# content %>
</div>
```

Compact card (dashboard list items):
```erb
<div class="border border-stone-200 rounded-md p-4">
  <%# content %>
</div>
```

Empty state:
```erb
<div class="border border-stone-200 border-dashed rounded-md p-8 text-center">
  <p class="text-sm text-stone-400 mb-2">Nothing here yet.</p>
</div>
```

## Links

```erb
<%# Standard link %>
class: "text-sage-700 hover:text-sage-900 transition-colors"

<%# Muted link %>
class: "text-stone-400 hover:text-stone-600 transition-colors"

<%# Back link %>
<%= link_to "&larr; Back".html_safe, path, class: "text-sm text-stone-400 hover:text-stone-600 transition-colors" %>
```

## Avatar / Initials

With image:
```erb
<%= image_tag user.profile_image.variant(resize_to_fill: [72, 72]), class: "rounded-full w-[72px] h-[72px] object-cover" %>
```

Without image (initials fallback):
```erb
<div class="w-[72px] h-[72px] rounded-full bg-sage-100 flex items-center justify-center">
  <span class="text-sage-700 text-lg font-medium"><%= user.first_name[0] %><%= user.last_name[0] %></span>
</div>
```

Navbar avatar: `w-11 h-11` (44px touch target) with `text-sm` initials.
Smaller sizes: adjust `w-[N] h-[N]` and text size proportionally (e.g., `w-10 h-10` with `text-xs`, `w-5 h-5` with `text-[10px]`).
All interactive avatar elements must be at least 44px for touch targets.

## Status Badges

```erb
<span class="text-xs font-medium px-2 py-0.5 rounded-full <%= badge_class %>">
  <%= status.titleize %>
</span>
```

Badge classes are in `app/helpers/jobs_helper.rb` — use `job_status_badge_class()` and `application_status_badge_class()`.

## Flash Messages

```erb
<div class="<%= type == 'notice' ? 'bg-sage-50 text-sage-800 border-sage-200' : 'bg-red-50 text-red-800 border-red-200' %> border px-4 py-3 rounded-md text-base mb-4">
  <%= message %>
</div>
```

## Spacing Conventions

- Between form fields: `space-y-4` or `space-y-5`
- Between major sections: `space-y-8`
- Two-column grids: `grid grid-cols-2 gap-4`
- Responsive grids: `grid grid-cols-1 lg:grid-cols-2 gap-10`
- Detail section vertical rhythm: `space-y-4` with `mb-5` per block
- Section dividers: `border-t border-stone-200 pt-6`

## Navbar

- Height: `h-16` (64px — fits 44px buttons/avatars with breathing room)
- Background: `bg-white/80 backdrop-blur-sm`
- Border: `border-b border-stone-200`
- Content constrained to `max-w-4xl mx-auto px-6`

## Transitions

Use `transition-colors` on all interactive elements. No other transition types used.
