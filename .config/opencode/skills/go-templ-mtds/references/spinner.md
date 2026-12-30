# Spinner

En spinner er et visuelt element som viser at noe laster eller er i gang.

## Kode
- Bruk klassen `spinner` på typisk `<span>`
Example: stories.Default

## Størrelser
- Bruk `data-size="xs | sm | md | lg"`
Example: stories.Sizes

## Tekst
- Skriv tekst inni for dersom du ønsker
Example: stories.WithText

- Legg på `data-state="complete"` for å få huke-animasjon
Example: stories.WithStateComplete

## Eksempel i templ
- **Element:** `span`
- **Templ:** `Spinner`
- **Bruk:** `@Spinner(templ.Attributes{}) { ... }`

```templ
@Spinner {
	...
}
```
