import type { ui } from "./content";
import When from "./when.astro";
export { When };

export const defaultLang = "en";

export type TranslationFunction = (
  key: keyof (typeof ui)[typeof defaultLang]
) => string;

export function useTranslations(
  lang: string = defaultLang
): TranslationFunction {
  // @ts-expect-error Checking defaultLang if lang fails makes this type secure.
  return (key) => ui[lang][key] ?? ui[defaultLang][key];
}
