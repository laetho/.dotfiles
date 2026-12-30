# App

App er en forhåndsdefinert layoutkomponent som gir et enkelt startpunkt å bygge videre på når du skal tegne eller utvikle en ny applikasjon.

## Kode
- Bruk klassen `app` på typisk `<body>` eller et element inni
- Legg inn `<header>`, `<dialog role="navigation">` (for sidemeny), `<main>` og evt. `<footer>`
- Alle elemetene er valgfrie, og kan grupperes i `<div>`-er for [island-architecture](https://www.patterns.dev/vanilla/islands-architecture/)
- Bruk `data-app-expanded="mobile | desktop"` på elementer ønsker å vise noe kun på en skjermstørrelse (f.eks kun vise sideområde-knapp på mobil)
Example: stories.Default

## Ekspander og minimer sideområde
- Legg en `<button>` med klassen `button` og `command="show-modal" commandfor="mtds-sidebar"` før `<dialog role="navigation" id="mtds-sidebar">` for å få automatisk ekspandering/minimering av sideområde
- Bruk `data-app-expanded="true | false"` på elementer for å vises/skjules basert på ekspandert/minimert sideområde
- Visning huskes automatisk mellom sidevisninger ved bruk av `localStorage`
Example: stories.Default

## Sticky sideområde
- Legg en `<div>` med klassen `sticky` rundt alt innholdet inni `<dialog role="navigation">`
- Dette gir deg en avansert implementasjon av sticky, som tar hensyn til scroll-retning
Example: stories.Default

## Mobil bunnmeny
- Bruk `data-variant="mobilebar"` på `.app` for å få en mobil bunnmeny
- Burde kun benyttes om du har 5 menypunkter eller færre
- Titler, skillelinjer og elementer med `data-app-expanded="false"` skjules
Example: stories.WithMobileBar

## Programatisk ekspander/minimer
- `toggleAppExpand()` veksler mellom ekspandert og minimert
- `toggleAppExpand(true)` tvinger ekspandert
- `toggleAppExpand(false)` tvinger minimert
Example: stories.WithCustomToggle

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-variant` | any | - | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
	"aria-describedby": "example",
	"aria-label": "example",
}
```


## Eksempel i templ
- **Element:** `div`
- **Templ:** `App`
- **Bruk:** `@App(templ.Attributes{}) { ... }`

```templ
@App(templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
}) {
	...
}
```
