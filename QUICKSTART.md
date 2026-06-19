# Quick Start Guide

Get your UK business website up and running in minutes.

---

## Option 1: Use Claude CLI (Recommended) ⭐

This is the easiest way! Claude will ask you questions and handle everything automatically.

### Steps:

1. **Open Claude CLI** in your terminal

2. **Say this:**
   ```
   Read /Users/ed/edthedev/local-business-template/SETUP_INSTRUCTIONS.txt
   and help me set up a new business website
   ```

3. **Answer the questions** Claude asks about your business

4. **Done!** Claude will:
   - Create the GitHub repository
   - Customize all the content
   - Install dependencies
   - Set up git and push

---

## Option 2: Manual Setup

If you prefer to do it yourself, follow these steps.

### Prerequisites

- Node.js 20+ installed
- GitHub CLI (`gh`) installed and authenticated
- Git installed

### Step 1: Create from Template

```bash
# Create new repository from template
gh repo create my-business-name --template insidejob/local-business-template --public --clone

# Navigate into the project
cd my-business-name
```

### Step 2: Customize

Run the initialization script with your business details:

```bash
./init.sh "Business Name" "type" "phone" "email" "street" "city" "postcode" "palette"
```

**Example:**
```bash
./init.sh "Bella's Salon" "salon" "+44 20 7891 2345" "hello@bellassalon.co.uk" "42 Kings Road" "London" "SW3 4UT" "warm"
```

**Business Types:**
- `salon`, `cafe`, `restaurant`, `spa`, `pub`
- `trade`, `clinic`, `legal`, `consulting`, `gym`, `creative`

**Color Palettes:**
- `warm` - Terracotta & mustard (salons, cafes, restaurants)
- `professional` - Teal & copper (trades, clinics, legal)
- `bold` - Blue & orange (pubs, gyms, creative)

### Step 3: Install & Preview

```bash
# Install dependencies
npm install

# Start development server
npm run dev
```

Visit http://localhost:4321 to see your site!

### Step 4: Deploy to Netlify

#### A. Push to GitHub

```bash
git add .
git commit -m "feat: initial setup for my business"
git push
```

#### B. Deploy on Netlify

1. Go to [app.netlify.com/start](https://app.netlify.com/start)
2. Click "Import from Git"
3. Select your repository
4. Build settings are auto-detected from `netlify.toml`
5. Click "Deploy site"

#### C. Enable CMS

After deployment:

1. Go to **Site settings → Identity**
2. Click **Enable Identity**
3. Go to **Identity → Registration**
4. Set to **Invite only**
5. Click **Enable Git Gateway**
6. Go to **Identity** tab
7. Click **Invite users**
8. Add your email
9. Check your email and accept the invite

Now you can access the CMS at: `https://your-site.netlify.app/admin`

---

## What Next?

### Edit Content

Access the CMS at `/admin` (after deployment) to edit:
- Business information
- Services
- Testimonials
- Opening hours
- Contact details
- Color palette

### Customize Design

**Change colors:**
Edit `src/content/site/settings.json`:
```json
{
  "palette": "professional"
}
```

**Adjust design system:**
Edit `src/styles/design-tokens.css` to customize:
- Font families
- Color values
- Spacing
- Typography scale

**Modify layout:**
Components are in `src/components/` - edit any `.astro` file

### Add Content

**Add a new service:**
Create a file in `src/content/services/` like `my-service.json`:
```json
{
  "title": "New Service",
  "description": "Description here",
  "price": "From £50",
  "duration": "60 minutes",
  "featured": true,
  "order": 4
}
```

**Add a testimonial:**
Create a file in `src/content/testimonials/`:
```json
{
  "name": "John Smith",
  "role": "Regular Customer",
  "content": "Great service!",
  "rating": 5,
  "featured": true,
  "date": "2026-01-09"
}
```

### Replace Images

Replace placeholder images with your own:
- Upload to `public/uploads/` folder
- Or use external URLs
- Update image paths in CMS or content files

---

## Common Commands

```bash
# Development
npm run dev              # Start dev server

# Build & preview
npm run build            # Build for production
npm run preview          # Preview production build

# Check for issues
npm run astro check      # Type check and validation
```

---

## Project Structure

```
my-business/
├── src/
│   ├── content/          # Your content (editable via CMS)
│   │   ├── site/         # Business info, hours, contact
│   │   ├── services/     # Your services
│   │   └── testimonials/ # Customer reviews
│   ├── components/       # Reusable UI components
│   ├── layouts/          # Page layouts
│   ├── pages/            # Website pages (routes)
│   └── styles/           # CSS and design tokens
├── public/
│   ├── admin/            # CMS interface
│   └── uploads/          # Your images
└── netlify.toml          # Deployment config
```

---

## Troubleshooting

### Build fails locally

```bash
npm run build
```

Check the error message. Common issues:
- Invalid JSON in content files
- Missing required fields
- Syntax errors in `.astro` files

### CMS not loading

1. Check Netlify Identity is enabled
2. Check Git Gateway is enabled
3. Try logging out and back in
4. Check browser console for errors

### Forms not working

1. Check the form has `data-netlify="true"` attribute
2. Check form has a `name` attribute
3. Forms only work on deployed Netlify sites (not localhost)
4. Check Netlify dashboard → Forms tab

### Can't push to GitHub

```bash
gh auth login
```

Then try pushing again.

---

## Need Help?

- **Template issues:** Open an issue on GitHub
- **Astro docs:** [docs.astro.build](https://docs.astro.build)
- **Netlify docs:** [docs.netlify.com](https://docs.netlify.com)
- **Sveltia CMS docs:** [github.com/sveltia/sveltia-cms](https://github.com/sveltia/sveltia-cms)

---

## Tips

- Preview changes locally with `npm run dev` before pushing
- Use the CMS for content changes (cleaner workflow)
- Keep git commits small and focused
- Test the site on mobile devices
- Optimize images before uploading (use tools like TinyPNG)
- Set up Google Analytics via Netlify if needed

---

Ready to build? Let's go! 🚀
