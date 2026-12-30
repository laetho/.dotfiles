# Popover

Popover vises over andre elementer i grensesnittet og er koblet til et spesifikt element. Den brukes til å vise tilleggsinformasjon, interaktive elementer eller korte forklaringer uten å navigere bort fra siden. Popover kan brukes som en utvidet løsning når tooltip ikke strekker til.

## Kode
- Legg klassen `popover`, attributten `popover` og `id` på `<div>` eller `<menu>`
- Legg `popovertarget="ID"` på typisk `<button>` som trigger element
- Plassiering vil automatisk tilpasse seg scroll og tilgjengelig plass


Example: stories.Default

## Skikk og bruk
designsystem. </div>

## Nedtrekksmeny / Dropdown
- Bruk `<menu>` med `<li><button type="button">` eller ` <li><a>` som barn
- Dersom du legger `<a>` inni en `popover`, vil den automatsk lukke popoveren på klikk, med mindre du setter `popovertargetaction="show"` eller kjører `event.preventDefault()` på `onClick`

Example: stories.Dropdown

## Placement
- Bruk `data-placement="top | top-start | top-end | right | right-start | right-end | bottom | bottom-start | bottom-end | left | left-start | left-end"` for å plassere popoveren
- Popover vil alltid legge seg der det er plass i skjermbildet
Example: stories.Placement

## Lukkeknapp
- Bruk `popovertargetaction="hide"` på `<button>` (eller `<a>` dersom du lager en SPA) for å lage lukkeknapp:
Example: stories.WithClose

## Tekst inline
- Bruk `data-popover="inline"` på `<button>` for popover fra brødtekst:
Example: stories.WithTextInline

## Pil
- Bruk `data-arrow` på `<button>` for å få ikon:
Example: stories.WithArrow

## Egendefinert ikon
- Du kan vise/skjule innhold ved bruke attributten `data-pressed="true | false"` på barn:
Example: stories.WithIcon

## Skillelinje
- Bruk `<li><hr />` i `<menu>` for å få skillelinje:
Example: stories.WithDivider

## Scroll
- Bruk `data-overscroll="contain"` for å holde popover høyde innen skjermbildet:
Example: stories.WithOverscroll

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-overscroll` | any | - | optional | - |
| `data-placement` | any | - | optional | - |
| `data-position` | any | - | optional | @deprecated Use `data-placement` instead. |
| `popover` | any | - | optional | - |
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
- **Templ:** `Popover`
- **Bruk:** `@Popover(templ.Attributes{}) { ... }`

```templ
@Popover(templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
}) {
	...
}
```
