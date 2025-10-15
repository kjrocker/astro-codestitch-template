import type { ui } from "./content";
import type { Locales } from "./types";
import When from "./when.astro";
export { When };

export const defaultLang = "en" as const;

type DefaultKeys = keyof (typeof ui)[typeof defaultLang];

export interface TranslationFunction<
  Lang extends Locales = "en",
  Keys extends string = DefaultKeys
> {
  (key: Keys): string;
  map: (map: Record<Lang, string>) => string;
}

export const useTranslations = <Lang extends Locales, Keys extends string>(
  lang: Lang = defaultLang as Lang
): TranslationFunction<Lang, Keys> => {
  const t = (key: Keys) => ui[lang][key] ?? ui[defaultLang][key];
  t.map = (map: Record<Lang, string>) => map[lang];
  return t as TranslationFunction<Lang, Keys>;
};
