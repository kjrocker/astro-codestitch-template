const home = {
  en: {
    "home.hero.header": "Test",
    "home.hero.cta": "Book a call",
    "home.hero.content": `At ArchiStitch, we seamlessly blend innovative design with
        functionality, creating spaces that inspire, elevate, and endure. From
        visionary concepts to flawless execution, we craft architectural
        masterpieces tailored to your lifestyle.`,
  },
  nl: {},
};

export const ui = {
  en: {
    "nav.home": "Home",
    "nav.about": "About",
    "nav.twitter": "Twitter",
    "home.hero.topper": "Plan for secure future",
    ...home.en,
  },
  nl: {
    "nav.home": "Accueil",
    "nav.about": "À propos",
    ...home.nl,
  },
} as const;
