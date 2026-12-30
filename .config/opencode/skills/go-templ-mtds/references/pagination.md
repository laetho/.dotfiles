# Pagination

Pagination er en liste med knapper som brukes for å navigere mellom ulike sider med innhold, for eksempel søkeresultater eller tabeller.

## Kode
- Bruk klassen `pagination` på `<ds-pagination>`
- Legg `<ul><li>` inni, med `<a class="button">` eller `<button type="button" class="button">`
- Legg inn tom `<li>` der du ønsker ellipsis (&hellip;)
- Legg `aria-current="page"` på valgt side
- Legg `<a aria-disabled="true"` eller `<button disabled` for ugyldig forrige/neste
Example: stories.WithLinks

## Knapper
- Bruk `<button type="button">` istedenfor `<a>` dersom du bygger en SPA
Example: stories.WithButtons

## Størrelser
- Bruk `data-size="sm | md | lg"`
Example: stories.Sizes

## Varianter/farger
- Bruk `data-variant="secondary | primary"`, hvor `secondary` er default
- `data-variant="primary"` er nyttig når paginering ligger på grå bakgrunn
Example: stories.Variants

## Javascript-hjelper
1. Bruk JS-hjelperen for å generere steg og tilhørende attributter:
```tsx

current: 1,
total: 20,
show: 7, // Optional, shows all if not proivded
```
2. Du får et hendig `object` i retur, som kan brukes til å generere HTML:
```ts
prev: number; // Previous page, 0 if no previous
next: number; // Next page, 0 if no next
current: 'page' | false; // Value of `aria-current`
page: number;     // Page number or 0 if ellipsis
```
Example: stories.WithHelper

## Eksempel i templ
- **Element:** `ds-pagination`
- **Templ:** `Pagination`
- **Bruk:** `@Pagination(templ.Attributes{}) { ... }`

```templ
@Pagination {
	...
}
```
