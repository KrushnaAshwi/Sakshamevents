# ============================================================
# Stage 1: Dependencies
# ============================================================
FROM node:20-alpine AS deps

WORKDIR /app

# Install build tools needed for native modules
RUN apk add --no-cache libc6-compat

# Copy package manifests
COPY package.json package-lock.json ./

# Install all dependencies (including devDeps needed for build)
RUN npm ci --frozen-lockfile

# ============================================================
# Stage 2: Builder
# ============================================================
FROM node:20-alpine AS builder

WORKDIR /app

# Copy installed node_modules from deps stage
COPY --from=deps /app/node_modules ./node_modules

# Copy the full source
COPY . .

# Build args — these are baked into the static client bundle at build time.
# Pass them via: docker build --build-arg VITE_SUPABASE_URL=...
ARG VITE_SUPABASE_URL
ARG VITE_SUPABASE_ANON_KEY
ARG VITE_CLOUDINARY_CLOUD_NAME
ARG VITE_CLOUDINARY_UPLOAD_PRESET

# Set env vars so Vite can inject them into the bundle
ENV VITE_SUPABASE_URL=$VITE_SUPABASE_URL
ENV VITE_SUPABASE_ANON_KEY=$VITE_SUPABASE_ANON_KEY
ENV VITE_CLOUDINARY_CLOUD_NAME=$VITE_CLOUDINARY_CLOUD_NAME
ENV VITE_CLOUDINARY_UPLOAD_PRESET=$VITE_CLOUDINARY_UPLOAD_PRESET

# Use the node preset for SSR (not cloudflare/netlify/vercel)
ENV NITRO_PRESET=node-server

# Build the app — outputs to .output/
RUN npm run build

# ============================================================
# Stage 3: Production Runner
# ============================================================
FROM node:20-alpine AS runner

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

# Create a non-root user for security
RUN addgroup --system --gid 1001 nodejs \
 && adduser  --system --uid 1001 app

# Copy only the built output from the builder stage
# TanStack Start / Nitro outputs a self-contained server to .output/
COPY --from=builder --chown=app:nodejs /app/.output ./.output

# Switch to non-root user
USER app

EXPOSE 3000

# Run the Nitro node-server entry
CMD ["node", ".output/server/index.mjs"]
