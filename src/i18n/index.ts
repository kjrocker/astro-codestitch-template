import type { ui } from "./content";
import When from "./when.astro";
export { When };

export type Locales = "en" | "nl";
export const defaultLang: Locales = "en";

type Keys = keyof (typeof ui)[typeof defaultLang];

export interface TranslationFunction<Lang extends Locales = "en"> {
  (key: Keys): string;
  map: (map: Record<Lang, string>) => string;
}

/**
 * Create functions with 'const t = useTranslations(Astro.currentLocale)'
 * t("<string-key>") for long blocks of text
 * t.map({ en: "english", nl: "dutch" }) for short phrases
 */
export const useTranslations = <Lang extends Locales>(
  lang: Lang = defaultLang as Lang,
): TranslationFunction<Lang> => {
  // @ts-expect-error Doing the internal types is annoying, so I don't.
  const t = (key: Keys) => ui[lang][key] ?? ui[defaultLang][key];
  t.map = (map: Record<Lang, string>) => map[lang];
  return t as TranslationFunction<Lang>;
};
