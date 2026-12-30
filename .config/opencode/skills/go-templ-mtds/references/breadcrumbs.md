# Breadcrumbs

Brukes til å hjelpe brukerne med å forstå hvor de er i en struktur, for eksempel på en nettside.

## Kode
- Bruk klassen `breadcrumbs` på `<ds-breadcrumbs>`
- Legg `<ol>` inni, med `<li><a>` som barn
- Siste `<a>` får automatisk `aria-current="page"`
- Hvis `<a>` ligger direkte i `<nav>` vil denne være [tilbakeknapp](#tilbakeknapp)

Example: stories.Default

## Tilbakeknapp
- Tilbakeknapp vises alltid dersom kun `<a>` er barn av `<nav>`
- Tilbakeknapp vises kun på mobil dersom `<a>` og `<ol>` er barn av `<nav>`

Example: stories.WithBackbutton

## Størrelser
- Bruk `data-size="sm | md | lg"`

Example: stories.Sizes

## Uten lenker
- Bruk `<div>` istedenfor `<nav>` og `<span>` istedenfor `<a>`

Example: stories.WithoutLinks

## Eksempel i templ
- **Element:** `ds-breadcrumbs`
- **Templ:** `Breadcrumbs`
- **Bruk:** `@Breadcrumbs(templ.Attributes{}) { ... }`

```templ
@Breadcrumbs {
	...
}
```
