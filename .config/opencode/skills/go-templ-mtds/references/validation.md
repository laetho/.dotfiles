# Farger

Validation sjekker om dataene brukeren har angitt i et skjema eller et input-felt er gyldige i forhold til forhåndsdefinerte regler. Den gir tilbakemelding til brukeren om eventuelle feil og forhindrer at ugyldige data sendes videre til systemet.

## Kode
- Legg klassen `validation` på typisk `<div>`
- Bruk `data-field="validation"` eller `data-field="counter"` for å knytte validering til et [field](?path=/docs/designsystem-field--docs)
Example: stories.Default

- Bruk `data-color="danger | success | info | warning"`
Example: stories.Colors

## Eksempel i templ
- **Element:** `div`
- **Templ:** `Validation`
- **Bruk:** `@Validation(templ.Attributes{}) { ... }`

```templ
@Validation {
	...
}
```
