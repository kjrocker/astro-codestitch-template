# Plan Site Command

Create a comprehensive site plan for a static landing page website. The plan will be saved to PLAN.md as a checklist for tracking development progress.

## Process

### 1. Gather Basic Information

Ask concisely:

1. Business/site name
2. Business type (e.g., restaurant, law firm, SaaS, consulting)
3. Primary site goal (generate leads, sell products, provide information, book appointments)
4. Target audience

### 2. Confirm Standard Pages

Present standard structure:
- Home (landing page with multiple sections)
- About
- Services (or Products, depending on business type)
- Contact

Ask: "Add, remove, or modify any pages?"

### 3. Identify Additional Pages

Based on business type, suggest relevant pages:

**Service-based:** Individual service pages (if 3+ services), locations, team, portfolio/case studies, FAQ

**E-commerce:** Product categories, product details, cart/checkout

**Restaurant/hospitality:** Menu, reservations, locations, private events

**Professional services:** Practice areas/specialties, provider bios, case results, resources/blog

Ask targeted questions:
- Number of services/products? Need individual pages?
- Multiple locations? Need location-specific pages?
- Team section? Individual bios needed?

### 4. Define Sections for Each Page

For each page, suggest appropriate sections based on CodeStitch categories (reference category-list.html).

**Home page sections:**
- Navigation (with/without dropdown/top bar)
- Hero Section
- Services/Products showcase (3-card, 4-card, 6-card)
- Why Choose Us / Value Proposition
- Stats (if applicable)
- Reviews/Testimonials (2-card, 3-card, or single)
- Call to Action
- Footer

**About page:**
- Page Banner
- Side By Side (company story)
- Meet Our Team (card count based on team size)
- Stats or Milestones
- Why Choose Us
- Call to Action

**Services page:**
- Page Banner
- Services showcase (card grid)
- Steps/Process (3-4 steps)
- FAQ
- Call to Action

**Contact page:**
- Page Banner
- Contact Form
- Contact Info (address, phone, hours)
- Map (if physical location)
- Call to Action

For each page ask: "Suggested sections: [list]. Modify?"

### 5. Annotate Multi-Entry Sections

For sections with multiple items (cards, services, team members, etc.), ask for specific entries.

Examples:
- **Services (3-Card):** Ask for 3 service names
- **Meet Our Team (4-Card):** Ask for 4 names/roles
- **Reviews (3-Card):** Ask for 3 customer names or use "Customer testimonial"

Only need structural headers/placeholders, not full content.

### 6. Generate PLAN.md

Create PLAN.md with this structure:

```markdown
# Site Plan: [Business Name]

**Business Type:** [Type]
**Primary Goal:** [Goal]
**Target Audience:** [Audience]

---

## Pages and Sections

### Home Page
- [ ] Navigation - Main navigation with logo and menu
- [ ] Hero Section - Introduction with headline, description, and CTA
- [ ] Services (3-Card) - Primary service offerings
  - Service 1: [Name]
  - Service 2: [Name]
  - Service 3: [Name]
- [ ] Why Choose Us - Value propositions and differentiators
- [ ] Reviews (3-Card) - Customer testimonials
  - Review 1: [Customer name]
  - Review 2: [Customer name]
  - Review 3: [Customer name]
- [ ] Call to Action - Conversion-focused CTA
- [ ] Footer - Site links, contact info, legal

### About Page
- [ ] Page Banner - Interior page header
- [ ] Side By Side - Company story with supporting image
- [ ] Meet Our Team (4-Card) - Key team members
  - Team Member 1: [Name - Role]
  - Team Member 2: [Name - Role]
  - Team Member 3: [Name - Role]
  - Team Member 4: [Name - Role]
- [ ] Stats - Company metrics and achievements
- [ ] Call to Action - Connect CTA

[Continue for each page...]

---

## Notes

- [Special requirements or considerations]
- [Technical notes: integrations, forms, etc.]
```

### 7. Important Guidelines

- Keep tone concise and technical (user is a developer)
- Ask follow-up questions for clarity
- Suggest sections proactively based on industry best practices
- Keep descriptions brief and clear
- Omit layout/formatting details unless specifically relevant
- **Multi-entry sections: Use non-checkbox sub-items (plain list items with headers)**
- Gather info progressively
- Confirm final structure before writing PLAN.md

### 8. After Creating PLAN.md

Inform user:
- Plan created at PLAN.md
- Can edit directly
- Checklist tracks section implementation progress
- Reference when using template workflow (setup.sh, template.json)

Start by asking for business/site name.
