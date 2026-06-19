# Local Business Template

Production-ready website template for UK local businesses.

---

## 🚀 Easiest Way: Use Claude CLI ⭐

**In a new Claude CLI session, just say:**

```
Read /Users/ed/edthedev/local-business-template/SETUP_INSTRUCTIONS.txt
and help me set up a new business website
```

**Claude will:**
1. Ask you questions (business name, type, contact details, etc.)
2. Create everything automatically
3. Generate appropriate content based on business type
4. Configure colors and styling
5. Push to GitHub

**Done in 2 minutes!** No templates to fill out, no commands to remember.

---

## 🛠️ Manual Method (If You Prefer)

```bash
gh repo create my-business --template insidejob/local-business-template --public --clone
cd my-business
./init.sh "Business Name" "type" "+44 20 1234 5678" "email@business.co.uk" "123 High St" "London" "SW1A 1AA" "warm"
npm install
npm run dev
```

📖 **Details:** [QUICKSTART.md](QUICKSTART.md)

---

## ✨ What's Included

- ✅ **Distinctive Design** - NO generic AI slop! Space Grotesk + DM Sans fonts
- ✅ **3 Color Palettes** - Warm, Professional, Bold (NO purple gradients!)
- ✅ **Astro + Tailwind** - Fast, modern, static site generation
- ✅ **Sveltia CMS** - Client-friendly content editing at /admin
- ✅ **Netlify Ready** - Forms, hosting, Git Gateway built-in
- ✅ **Mobile-First** - Genuinely responsive, asymmetric layouts
- ✅ **UK-Optimized** - Phone formats, addresses, postcodes, £ currency

---

## 🎨 Design Features

**Typography:**
- Extreme weight contrasts (200 vs 800)
- 3x size jumps between hierarchy levels
- Professional fonts (Space Grotesk + DM Sans)

**Colors:**
- **Warm** - Terracotta & mustard (salons, cafes, restaurants)
- **Professional** - Teal & copper (trades, clinics, legal)
- **Bold** - Blue & orange (pubs, gyms, creative)

**Layout:**
- Asymmetric compositions
- Generous whitespace
- Unexpected but functional
- Subtle animations

---

## 📁 Project Structure

```
local-business-template/
├── public/
│   └── admin/              # Sveltia CMS interface
│       ├── index.html
│       └── config.yml      # CMS configuration
├── src/
│   ├── content/            # Content collections
│   │   ├── config.ts       # Zod schemas
│   │   ├── site/           # Site-wide settings
│   │   ├── services/       # Service entries
│   │   └── testimonials/   # Customer testimonials
│   ├── components/         # Astro components
│   │   ├── Hero.astro
│   │   ├── Services.astro
│   │   ├── Testimonials.astro
│   │   └── Contact.astro
│   ├── layouts/
│   │   └── BaseLayout.astro
│   ├── pages/              # Routes
│   │   ├── index.astro
│   │   ├── services.astro
│   │   └── contact.astro
│   └── styles/
│       ├── global.css
│       └── design-tokens.css  # 3 color palettes
├── init.sh                 # Template customization script
├── netlify.toml            # Netlify configuration
└── package.json
```

---

## 🧞 Commands

| Command | Action |
| :-- | :-- |
| `npm install` | Install dependencies |
| `npm run dev` | Start dev server at `localhost:4321` |
| `npm run build` | Build production site to `./dist/` |
| `npm run preview` | Preview build locally |

---

## 🚀 Deployment

### Netlify (Recommended)

1. Push to GitHub
2. Go to [app.netlify.com](https://app.netlify.com/start)
3. Connect your repository
4. Build settings are auto-detected from `netlify.toml`
5. Click "Deploy site"
6. Enable Netlify Identity for CMS:
   - Site settings → Identity → Enable Identity
   - Registration → Set to "Invite only"
   - Enable Git Gateway

### Access CMS

After deployment, access the content editor at:
```
https://your-site.netlify.app/admin
```

---

## 📝 Customization

### Content (via CMS at /admin)

- Business information (name, phone, email, address)
- Opening hours
- Services (title, description, price, image)
- Testimonials
- Social media links
- Color palette selection

### Design (via code)

**Change color palette:**
Edit `src/content/site/settings.json`:
```json
{
  "palette": "warm"  // or "professional" or "bold"
}
```

**Customize design tokens:**
Edit `src/styles/design-tokens.css` to adjust:
- Font families
- Color values
- Spacing scale
- Typography scale

**Add/modify components:**
Components are in `src/components/`

---

## 🎯 Business Types Supported

The template automatically generates appropriate content for:

- Salons & Spas
- Cafes & Restaurants
- Pubs & Bars
- Trades (plumbers, electricians, builders)
- Clinics & Medical
- Legal & Consulting
- Gyms & Fitness
- Creative Agencies

---

## 💡 Tips

- Edit content via the CMS at `/admin` after deployment
- Color palette affects the entire site automatically
- Use placehold.co for placeholder images: `https://placehold.co/800x600`
- Contact form submissions appear in Netlify dashboard
- All content is version-controlled in Git

---

## 🆘 Troubleshooting

**Template not found?**
- Verify this repo is marked as template (Settings → Template repository)

**gh command not found?**
```bash
brew install gh
gh auth login
```

**CMS not working?**
- Enable Netlify Identity in site settings
- Enable Git Gateway
- Invite yourself as a user

**Build failing?**
```bash
npm run build
```
Check error messages - usually missing content or invalid JSON

---

## 📝 License

MIT License - use freely for any project
