/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './pages/**/*.{js,ts,jsx,tsx}',
    './components/**/*.{js,ts,jsx,tsx}',
    './lib/**/*.{js,ts,jsx,tsx}',
  ],
  theme: {
    extend: {
      // "blue" follows the Branding page: --brand-* are set at runtime (lib/branding.tsx);
      // the fallbacks below are Tailwind's indigo, the default accent of an unbranded app.
      colors: {
        blue: {
          50: 'rgb(var(--brand-50, 238 242 255) / <alpha-value>)',
          100: 'rgb(var(--brand-100, 224 231 255) / <alpha-value>)',
          200: 'rgb(var(--brand-200, 199 210 254) / <alpha-value>)',
          300: 'rgb(var(--brand-300, 165 180 252) / <alpha-value>)',
          400: 'rgb(var(--brand-400, 129 140 248) / <alpha-value>)',
          500: 'rgb(var(--brand-500, 99 102 241) / <alpha-value>)',
          600: 'rgb(var(--brand-600, 79 70 229) / <alpha-value>)',
          700: 'rgb(var(--brand-700, 67 56 202) / <alpha-value>)',
          800: 'rgb(var(--brand-800, 55 48 163) / <alpha-value>)',
          900: 'rgb(var(--brand-900, 49 46 129) / <alpha-value>)',
        },
      },
      keyframes: {
        slideIn: {
          '0%': { transform: 'translateX(100%)' },
          '100%': { transform: 'translateX(0)' },
        },
      },
    },
  },
  plugins: [],
};
