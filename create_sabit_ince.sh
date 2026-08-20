#!/bin/bash
set -e
PROJE_ADI="sabit-ince"
ZIP_ADI="sabit-ince.zip"
mkdir -p "$PROJE_ADI"
cd "$PROJE_ADI"

cat > package.json << 'EOF'
{
  "name": "sabit-ince",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "prisma:generate": "prisma generate",
    "prisma:migrate": "prisma migrate dev",
    "prisma:seed": "ts-node prisma/seed.ts"
  },
  "dependencies": {
    "@prisma/client": "^5.22.0",
    "next": "14.2.5",
    "react": "^18",
    "react-dom": "^18",
    "next-auth": "^4.24.7",
    "next-intl": "^3.17.2",
    "stripe": "^16.12.0",
    "cloudinary": "^2.5.1",
    "tailwindcss": "^3.4.10",
    "ts-node": "^10.9.2",
    "typescript": "^5.5.4"
  },
  "devDependencies": {
    "@types/node": "^20",
    "@types/react": "^18",
    "@types/react-dom": "^18",
    "prisma": "^5.22.0"
  }
}
EOF

cat > tsconfig.json << 'EOF'
{
  "compilerOptions": {
    "target": "es5",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": true,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "plugins": [{ "name": "next" }],
    "paths": { "@/*": ["./src/*"] }
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
EOF

cat > next-env.d.ts << 'EOF'
/// <reference types="next" />
/// <reference types="next/image-types/global" />
EOF

cat > next.config.js << 'EOF'
const createNextIntlPlugin = require('next-intl/plugin');
const withNextIntl = createNextIntlPlugin();
module.exports = withNextIntl({
  images: { domains: ['res.cloudinary.com'] },
});
EOF

cat > tailwind.config.ts << 'EOF'
import type { Config } from 'tailwindcss'
const config: Config = {
  content: ['./src/**/*.{js,ts,jsx,tsx}'],
  theme: { extend: {} },
  plugins: [],
}
export default config
EOF

cat > postcss.config.js << 'EOF'
module.exports = { plugins: { tailwindcss: {}, autoprefixer: {} } }
EOF

cat > .env.example << 'EOF'
DATABASE_URL="postgresql://user:pass@localhost:5432/sabitince"
NEXTAUTH_SECRET="super-secret-key"
NEXTAUTH_URL="http://localhost:3000"
NEXT_PUBLIC_BASE_URL="http://localhost:3000"
STRIPE_SECRET_KEY="sk_test_..."
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY="pk_test_..."
CLOUDINARY_CLOUD_NAME="your-cloud"
CLOUDINARY_API_KEY="your-key"
CLOUDINARY_API_SECRET="your-secret"
EOF

cat > .gitignore << 'EOF'
node_modules
.next
.env
*.log
EOF

cat > README.md << 'EOF'
# Sabit İnce Web Sitesi
Kurulum için README'ye bakın.
EOF

mkdir -p prisma public/images messages src/app/api/auth/[...nextauth] src/app/api/checkout src/app/api/contents/[id] src/app/api/products src/app/api/media src/app/[locale]/biography src/app/[locale]/works src/app/[locale]/music src/app/[locale]/videos src/app/[locale]/news src/app/[locale]/events src/app/[locale]/shop/[slug] src/app/[locale]/checkout/success src/app/[locale]/checkout/cancel src/app/admin/contents/new src/app/admin/contents/[id]/edit src/app/admin/products/new src/app/admin/media src/app/admin/settings src/components/admin src/components/ui src/lib src/types

# ... (Tüm dosyalar burada aynen önceki mesajdaki gibi olacak)

cd ..
zip -r "$ZIP_ADI" "$PROJE_ADI"
echo "✅ Zip oluşturuldu: $ZIP_ADI"
bash create_sabit_ince.sh



