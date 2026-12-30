# Chart

## Kode
- Bruk elementet `<mtds-chart>`
- Bruk `data-variant="column | column-stacked | bar | bar-stacked | line | area | doughnut"`
- Sett inn en tabell som inneholder:
- Første rad med grupperings-ledetekster
- Andre rad og utover med dataserier, hvor første kolonne er dataserie-tittel
- **Merk:** Bruk av `thead`, `tbody` eller `th` er valgfritt - radene parses uansett
Example: stories.Default

## Stående stolpediagram
- Bruk `data-variant="column"` for stående søylediagram
- Bruk `data-variant="column-stacked"` for stablet gruppering

## Liggende stolpediagram
- Bruk `data-variant="bar"` for liggende søylediagram
- Bruk `data-variant="bar-stacked"` for stablet gruppering

## Linjediagram
- Bruk `data-variant="line"` for linjediagram eller  `data-variant="area"` for fylt linjediagram

## Kakediagram
- Bruk `data-variant="pie"` eller `data-variant="doughnut"` for Kakediagram

## Skjule elementer
- Bruk `data-legend="false"` for å skjule legend
- Bruk `data-dots="false"` for å skjule dotter i `data-variant="line | area"`
- Bruk `data-steps="false"` for å skjule steg-tekster
- Bruk `data-labels="false"` for å skjule grupperings-lekster


Du kan med andre ord styre hvilket dataset som har hvilken farge, ved å f.eks gjøre:

```css
/* Forskjellig farge for hver gruppe */
--mtdsc-chart-color-1: var(--mtds-color-charts-chart-c);
--mtdsc-chart-color-2: var(--mtds-color-charts-chart-b);
--mtdsc-chart-color-3: var(--mtds-color-charts-chart-a);

/* Forskjellig farge for hver verdi i samme gruppe: */
--mtdsc-chart-color-1-1: var(--mtds-color-charts-chart-c);
--mtdsc-chart-color-1-2: var(--mtds-color-charts-chart-b);
--mtdsc-chart-color-1-3: var(--mtds-color-charts-chart-a);
```

## Eksempel i templ
- **Element:** `mtds-chart`
- **Templ:** `Chart`
- **Bruk:** `@Chart(templ.Attributes{}) { ... }`

```templ
@Chart {
	...
}
```
