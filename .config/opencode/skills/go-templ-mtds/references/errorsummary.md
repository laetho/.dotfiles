# Error summary

ErrorSummary er en oppsummering av feil. Den gir brukeren oversikt over feil eller mangler som må rettes for å komme videre.

## Kode
- Bruk klassen `errorsummary` på `<ds-errorsummary>`
- Hver lenke skal være et anker som peker til `id` til relevante skjemafelt
- Legg `tabindex="-1"` på overskriften slik at den kan gå fokus
- Hvis `errorsummary` er synlig ved pageload: legg `autofocus` på overskriften
- Hvis `errorsummary` blir ved submit av skjema: flytt fokus til overskriften med `.focus()`
- **Merk:** Alle skjemafelt med feil skal ha en tilhørende [Validation](?path=/docs/designsystem-validation--docs). Errorsummary sin jobb er å gi en enkel oversikt og lenking alle feil.
- **Mønster:** [Se mønster for skjemafeilemeldinger](https://www.designsystemet.no/no/patterns/errors)

Example: stories.Default

## Komplett eksempel
Example: stories.WithForm

## Eksempel i templ
- **Element:** `ds-error-summary`
- **Templ:** `Errorsummary`
- **Bruk:** `@Errorsummary(templ.Attributes{}) { ... }`

```templ
@Errorsummary {
	...
}
```
