#!/bin/bash
# Initialize a new local business website from this template
# Usage: ./init.sh "Business Name" "business-type" "+44 20 1234 5678" "hello@business.co.uk" "123 High St" "London" "SW1A 1AA" "warm"

set -e

BUSINESS_NAME=$1
BUSINESS_TYPE=$2
PHONE=$3
EMAIL=$4
STREET=$5
CITY=$6
POSTCODE=$7
PALETTE=$8

if [ -z "$BUSINESS_NAME" ]; then
    echo "╔════════════════════════════════════════════════════════════════╗"
    echo "║      INITIALIZE UK BUSINESS WEBSITE FROM TEMPLATE             ║"
    echo "╚════════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Usage:"
    echo "  ./init.sh <business-name> <type> <phone> <email> <street> <city> <postcode> <palette>"
    echo ""
    echo "Example:"
    echo "  ./init.sh \"Bella's Salon\" \"salon\" \"+44 20 7123 4567\" \"hello@bellas.co.uk\" \"123 High St\" \"London\" \"SW1A 1AA\" \"warm\""
    echo ""
    echo "Business Types:"
    echo "  salon, cafe, restaurant, spa, pub, trade, clinic, legal, consulting, gym, creative"
    echo ""
    echo "Color Palettes:"
    echo "  warm         - For salons, cafes, restaurants, spas"
    echo "  professional - For trades, clinics, legal, consulting"
    echo "  bold         - For pubs, creative agencies, gyms"
    echo ""
    echo "📖 See SETUP_INSTRUCTIONS.txt for Claude CLI setup"
    echo ""
    exit 1
fi

echo "🚀 Initializing new business website: $BUSINESS_NAME"
echo ""

# Generate taglines based on business type
case "$BUSINESS_TYPE" in
    salon)
        TAGLINE="Exceptional beauty services, delivered with care"
        DESCRIPTION="Professional hair and beauty services in the heart of $CITY, combining expertise with a personal touch."
        ;;
    cafe|restaurant)
        TAGLINE="Delicious food, warm atmosphere"
        DESCRIPTION="Quality food and drink served fresh daily in a welcoming environment in $CITY."
        ;;
    spa)
        TAGLINE="Relax, restore, rejuvenate"
        DESCRIPTION="Premium spa treatments and wellness services designed to help you unwind and feel your best."
        ;;
    pub)
        TAGLINE="Great drinks, better company"
        DESCRIPTION="Your local pub in $CITY serving quality drinks and hearty food in a friendly atmosphere."
        ;;
    trade|plumber|electrician|builder)
        TAGLINE="Professional trades services you can trust"
        DESCRIPTION="Reliable, experienced tradespeople serving $CITY and surrounding areas with quality workmanship."
        ;;
    clinic|medical|dental)
        TAGLINE="Caring for your health and wellbeing"
        DESCRIPTION="Professional healthcare services delivered with compassion and clinical excellence in $CITY."
        ;;
    legal|solicitor)
        TAGLINE="Expert legal advice when you need it"
        DESCRIPTION="Experienced legal professionals providing clear, practical advice across a range of legal services."
        ;;
    consulting)
        TAGLINE="Strategic expertise, practical solutions"
        DESCRIPTION="Professional consulting services helping businesses grow and solve complex challenges."
        ;;
    gym|fitness)
        TAGLINE="Transform your fitness journey"
        DESCRIPTION="Modern fitness facility in $CITY with expert trainers and state-of-the-art equipment."
        ;;
    creative|agency)
        TAGLINE="Bold ideas, brilliant execution"
        DESCRIPTION="Creative agency delivering distinctive design and marketing solutions for ambitious brands."
        ;;
    *)
        TAGLINE="Exceptional service, delivered with care"
        DESCRIPTION="High-quality professional services for clients across $CITY and beyond."
        ;;
esac

# Update site settings JSON
echo "📝 Updating site settings"
cat > src/content/site/settings.json <<EOF
{
  "businessName": "$BUSINESS_NAME",
  "tagline": "$TAGLINE",
  "description": "$DESCRIPTION",
  "phone": "$PHONE",
  "email": "$EMAIL",
  "address": {
    "street": "$STREET",
    "city": "$CITY",
    "postcode": "$POSTCODE",
    "country": "United Kingdom"
  },
  "hours": {
    "monday": "9:00 AM - 5:00 PM",
    "tuesday": "9:00 AM - 5:00 PM",
    "wednesday": "9:00 AM - 5:00 PM",
    "thursday": "9:00 AM - 5:00 PM",
    "friday": "9:00 AM - 5:00 PM",
    "saturday": "10:00 AM - 2:00 PM",
    "sunday": "Closed"
  },
  "social": {
    "facebook": "https://facebook.com/yourbusiness",
    "instagram": "https://instagram.com/yourbusiness"
  },
  "palette": "$PALETTE"
}
EOF

# Update README.md
echo "📖 Updating README.md"
sed -i.bak "s/# Local Business Template/# $BUSINESS_NAME/" README.md
rm -f README.md.bak
sed -i.bak "s/Production-ready website template for UK local businesses./$TAGLINE/" README.md
rm -f README.md.bak

# Update package.json name
echo "📦 Updating package.json"
SLUG=$(echo "$BUSINESS_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | sed 's/[^a-z0-9-]//g')
sed -i.bak "s/\"name\": \"local-business-template\"/\"name\": \"$SLUG\"/" package.json
rm -f package.json.bak

# Update Netlify config
echo "🌐 Updating Netlify configuration"
sed -i.bak "s/your-business.netlify.app/$SLUG.netlify.app/" netlify.toml
rm -f netlify.toml.bak
sed -i.bak "s/your-business.netlify.app/$SLUG.netlify.app/" public/admin/config.yml
rm -f public/admin/config.yml.bak

# Remove template files
echo "🧹 Cleaning up template files"
rm -f init.sh SETUP_INSTRUCTIONS.txt

echo ""
echo "╔═══════════════════════════════════════════════════════════════════╗"
echo "║  ✅ BUSINESS WEBSITE INITIALIZED: $BUSINESS_NAME"
echo "╚═══════════════════════════════════════════════════════════════════╝"
echo ""
echo "🎨 Color Palette: $PALETTE"
echo "🏢 Business Type: $BUSINESS_TYPE"
echo "📍 Location: $CITY"
echo ""
echo "Next steps:"
echo "  1. npm install           # Install dependencies"
echo "  2. npm run dev           # Start development server"
echo "  3. Visit http://localhost:4321"
echo "  4. Edit content via /admin (after deployment)"
echo ""
echo "To deploy:"
echo "  1. git add . && git commit -m \"Initial setup\""
echo "  2. git push"
echo "  3. Connect to Netlify for automatic deployment"
echo ""
echo "📝 Customize your content:"
echo "  - Update services in src/content/services/"
echo "  - Update testimonials in src/content/testimonials/"
echo "  - Edit site settings in src/content/site/settings.json"
echo ""
echo "🎨 Customize your design:"
echo "  - Change color palette in site settings (warm/professional/bold)"
echo "  - Adjust design tokens in src/styles/design-tokens.css"
echo ""
