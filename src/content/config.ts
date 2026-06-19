import { defineCollection, z } from 'astro:content';

// Site-wide settings (singleton)
const siteCollection = defineCollection({
  type: 'data',
  schema: z.object({
    businessName: z.string(),
    tagline: z.string(),
    description: z.string(),
    phone: z.string(),
    email: z.string().email(),
    address: z.object({
      street: z.string(),
      city: z.string(),
      postcode: z.string(),
      country: z.string().default('United Kingdom'),
    }),
    hours: z.object({
      monday: z.string(),
      tuesday: z.string(),
      wednesday: z.string(),
      thursday: z.string(),
      friday: z.string(),
      saturday: z.string(),
      sunday: z.string(),
    }),
    social: z.object({
      facebook: z.string().url().optional(),
      instagram: z.string().url().optional(),
      twitter: z.string().url().optional(),
      linkedin: z.string().url().optional(),
    }),
    palette: z.enum(['warm', 'professional', 'bold']).default('warm'),
  }),
});

// Services collection
const servicesCollection = defineCollection({
  type: 'data',
  schema: z.object({
    title: z.string(),
    description: z.string(),
    price: z.string().optional(),
    duration: z.string().optional(),
    image: z.string().optional(),
    featured: z.boolean().default(false),
    order: z.number().default(0),
  }),
});

// Testimonials collection
const testimonialsCollection = defineCollection({
  type: 'data',
  schema: z.object({
    name: z.string(),
    role: z.string().optional(),
    content: z.string(),
    rating: z.number().min(1).max(5).default(5),
    image: z.string().optional(),
    featured: z.boolean().default(false),
    date: z.string(),
  }),
});

export const collections = {
  site: siteCollection,
  services: servicesCollection,
  testimonials: testimonialsCollection,
};
