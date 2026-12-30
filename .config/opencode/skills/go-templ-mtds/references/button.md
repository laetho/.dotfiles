# Button

Knapper lar brukeren utføre en handling.

## Kode
- Legg klassen `button` på typisk `<button>` eller `<a>`
- Husk `type="button"` hvis en `<button>` gjør noe annet enn å sende skjema
- Bruk `data-variant="primary | secondary | tertiary"`
- **Merk:** `data-variant="tertiary"` er default siden dette benyttes mest, men for å sikre god universell utforming må knappen da inneholde enten ikon og tekst, eller plasseres ved andre knapper.
**Viktig:** Dersom en knapp innholder personopplysninger, for eksempel navn, må du sette `data-analytics-name=""` for å unngå personopplysninger i analyse-logger
Example: stories.Default

## Størrelser
- Bruk `data-size="sm | md | lg"`
Example: stories.Sizes

## Farger
- Bruk `data-color="danger"` for å få rød knapp
Example: stories.Colors

## Innhold på en linje
- Bruk `<span data-nowrap>` rundt tekst dersom du ønsker å tvinge tekst til en linje
Example: stories.Nowrap

## Innholdsplassering
- Bruk `data-justify="start | center | end"` (`center` er default når *ikke* i `<menu>`)
Example: stories.Justify

## Pil og popover
- Legg på `data-arrow` (høyrestilt) eller `data-arrow="left | right"`
- Lasteindikator vil erstatte pil dersom disse kombineres
- Kombiner `popovertarget` + `data-arrow` for chevron
Example: stories.WithArrows

## Ikoner
- [Ikon fra phosphoricons.com](https://phosphoricons.com/) kan legges før eller etter tekst
Example: stories.WithIcons

## Spinner
- For `<button>`: Legg på `<button aria-busy="true" disabled`
- For `<a>`: Legg på `<a aria-busy="true" tabindex="-1"`
- Lasteindikator vil erstatte pil dersom disse kombineres
Example: stories.WithSpinner

## Full bredde
- Bruk `data-self="full"`
Example: stories.WithFullWidth

## Handlingsmeny
- Bruk `aria-label="Knappetekst her"` i stedet for innhold

Example: stories.WithMenu

## Pressed
- Bruk `<button>` med `aria-pressed="true"`
- Du kan vise/skjule innhold ved bruke attributten `data-pressed="true | false"` på barn
- **Merk:** Dersom neste element er `popover`, vil `data-pressed="true | false"` også fungere
Example: stories.Pressed

## Tooltip
- Bruk `data-tooltip="Hjelpetekst"`
- Bruk `data-tooltip-position="top | right | bottom | left"` for å endre plassering
- Teksten blir også automatisk tilgjengelig for skjermlesere
Example: stories.WithTooltip

## I meny
- Legger du `button` i `<menu><li>` vil knappene ha samme bredde og venstrestilt tekst
- Ved bruk av `aria-pressed="true"` (for `button`) eller `aria-current="page"` (for lenke) indikeres aktivt valg i menyen
Example: stories.InMenu

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `command` | string | - | optional | - |
| `commandfor` | string | - | optional | - |
| `data-arrow` | enum | `left`, `right` | optional | - |
| `data-command` | string | - | optional | @deprecated Use 'command' and 'commandfor' instead |
| `data-justify` | enum | `center`, `end`, `left`, `right`, `start` | optional | - |
| `data-nowrap` | boolean | - | optional | - |
| `data-self` | any | - | optional | - |
| `data-variant` | enum | `primary`, `secondary`, `tertiary` | optional | - |
| `href` | any | - | optional | - |
| `popovertarget` | string | - | optional | - |
| `popovertargetaction` | string | - | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"data-arrow": "left",
	"data-justify": "center",
	"data-variant": "primary",
	"aria-busy": "true",
	"aria-pressed": "true",
}
```


## Eksempel i templ
- **Element:** `button`
- **Templ:** `Button`
- **Bruk:** `@Button(templ.Attributes{}) { ... }`

```templ
@Button(templ.Attributes{
	"data-arrow": "left",
	"data-justify": "center",
	"data-variant": "primary",
}) {
	...
}
```
