export type NavigationItem = { label: string; href: string };

export type NavigationDropdown = {
  label: string;
  items: NavigationItem[];
};

export type Navigation = (NavigationItem | NavigationDropdown)[];

export function isDropdown(
  item: Navigation[number],
): item is { label: string; items: NavigationItem[] } {
  return "items" in item;
}
