/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        primary: {
          DEFAULT: "#2D5A27",
          dark: "#1a3d12",
          light: "#4a7c3e",
        },
        golden: "#F1C40F",
        dark: "#1a1a1a",
      },
    },
  },
  plugins: [],
}
