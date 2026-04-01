/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./app/**/*.{js,jsx}",
    "./components/**/*.{js,jsx}",
  ],
  theme: {
    extend: {
      colors: {
        volt: {
          purple: "#502379",
          "purple-light": "#6B35A0",
          "purple-dark": "#3A1558",
          yellow: "#FDC220",
          blue: "#82D0F4",
          green: "#1BBE6F",
          red: "#E63E12",
        },
      },
      fontFamily: {
        display: ['"Space Grotesk"', "sans-serif"],
        body: ['"DM Sans"', "sans-serif"],
      },
    },
  },
  plugins: [],
};
