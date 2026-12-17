const title = 'BesHandyman — Two-Sided Services Marketplace'
const previewDescription =
  'BesHandyman is an on-demand home services marketplace connecting local homeowners with vetted, independent handyman pros.'
const previewImage = {
  url: '/images/beshandyman-og.png',
  width: 1200,
  height: 630,
  alt: 'BesHandyman two-sided services marketplace: customers book a pro; the platform matches, books, and pays; providers get paid out. Build in progress.',
}

export const metadata = {
  title,
  description:
    'Lead full-stack developer and cloud architect for BesHandyman, an on-demand home services marketplace — Stripe Connect payouts, Twilio SMS, Mapbox geolocation, JWT auth, and AWS ECS/SES infrastructure.',
  // Link-preview card for this page. These replace (not merge with) the
  // site-wide openGraph/twitter objects in app/layout.js.
  openGraph: {
    type: 'website',
    url: './',
    siteName: 'Brian van Vlymen',
    title,
    description: previewDescription,
    images: [previewImage],
  },
  twitter: {
    card: 'summary_large_image',
    site: '@vanvlymenpaws',
    creator: '@vanvlymenpaws',
    title,
    description: previewDescription,
    images: [previewImage],
  },
}

export default function BesHandymanLayout({ children }) {
  return children
}
