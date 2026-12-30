# Badge

Badge er en ikke-interaktiv komponent som viser status med eller uten tall.

## Kode
- Legg innhold inni attributten `data-badge`
Example: stories.Default

## Farger
- Bruk `data-color` for å endre farge
Example: stories.Color

## Inni element
- Knapper og overskifter kan være forelder til `badge`
Example: stories.InElement

## Rundt element
- Dersom `badge` har elementer inni, vil den plassere seg i top-høyre hjørne
- Bruk `--mtdsc-badge-offset` om du trenger å flytte badge innover i elementet
Example: stories.WithPosition

## Eksempel i templ
- **Element:** `span`
- **Templ:** `Badge`
- **Bruk:** `@Badge(templ.Attributes{}) { ... }`

```templ
@Badge {
	...
}
```
