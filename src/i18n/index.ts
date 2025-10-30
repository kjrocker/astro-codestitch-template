import ui from "./content.json";
import When from "./when.astro";
export { When };

export type Locales = "en" | "nl" | "fr" | "de";
export const defaultLang = "en";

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
  lang: string = defaultLang as Lang,
): TranslationFunction<Lang> => {
  // @ts-ignore
  const t = (key: Keys) => ui[lang as Lang][key] ?? ui[defaultLang][key];
  t.map = (map: Record<Lang, string>) => map[lang as Lang];
  return t as TranslationFunction<Lang>;
};
