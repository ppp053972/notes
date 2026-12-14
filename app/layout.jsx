import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = {
  title: 'Personal PWA',
  description: 'Personal calendar and notes app',
  robots: 'noindex, nofollow',
  manifest: '/manifest.json',
  appleWebApp: { capable: true, statusBarStyle: 'black-translucent' },
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="sk" className="dark">
      <body className="bg-[#090D16] text-slate-50 min-h-screen">{children}</body>
    </html>
  );
}