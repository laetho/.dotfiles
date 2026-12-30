# Togglegroup

ToggleGroup lar brukeren ta valg som påvirker innholdet på siden. Komponenten består av en gruppe knapper som henger sammen og bare én knapp kan være valgt om gangen.

## Kode
- Bruk klassen `togglegroup` på `<fieldset>` med `focusgroup="radiogroup"` og `aria-label="LABEL-PÅ-GRUPPEN"`
- Legg `<label><input type="radio">` elementer inni med samme `name` og `checked` på valgt verdier
Example: stories.Default

## Skikk og bruk
> ✅ **Egnet til:**<br />Filtrering eller endring av visning av samme innhold

> ❌ **Uegnet til:**<br />Navigasjon eller erstatning for radio/checkbox

## Med lenker
- Hvis du ønsker lenker istedenfor radio-knapper: Bruk `<nav>`, ikke `<fieldset>`
- Bruk `aria-current="true"` på den aktive lenken
Example: stories.AsLinks

## Eksempel i templ
- **Element:** `fieldset`
- **Templ:** `Togglegroup`
- **Bruk:** `@Togglegroup(templ.Attributes{}) { ... }`

```templ
@Togglegroup {
	...
}
```
