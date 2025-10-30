export type NavigationItem = {
  label: string;
  href: string;
};

export type NavigationDropdown = {
  label: string;
  items: NavigationItem[];
};

export type NavigationList = (NavigationItem | NavigationDropdown)[];

export type NavigationProps = {
  // The href for the logo/header, defaults to "/"
  href: string;
  // The main navigation bar.
  navigation: NavigationList;
  // An optional call-to-action button
  navigationButton?: NavigationItem;
};
