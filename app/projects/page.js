import React from 'react'

// Placeholder route with no real content: keep it out of search results now that
// every page declares itself as its own canonical.
export const metadata = {
  robots: { index: false, follow: true },
}

export default function page() {
  return (
    <div>page</div>
  )
}
