# Tag

Tags er merkelapper som kan brukes til å kategorisere elementer eller kommunisere fremdrift, status eller prosess. Tags kan gi brukeren et raskere overblikk over innholdet. Bruk tags når innholdet har mange kategorier og det er hensiktsmessig å kunne skille mellom dem. Tags er statiske merkelapper; de kan ikke klikkes på.

## Kode
- Bruk klassen `tag` på typisk `<span>`
Example: stories.Default

## Størrelser
- Bruk `data-size="sm | md | lg"`
- `sm` er standard størrelse
Example: stories.Sizes

## Farger og ikon
- Bruk `data-color="neutral | info | success | warning | danger"`
Example: stories.WithIcon

## Egenvalgt ikon
- [Ikon fra phosphoricons.com](https://phosphoricons.com/) kan legges før tekst
Example: stories.WithIconOverwrite

## Tooltip
- Bruk `data-tooltip="Hjelpetekst"`
- Bruk `data-tooltip-position="top | right | bottom | left"` for å endre plassering
- Teksten blir også automatisk tilgjengelig for skjermlesere
Example: stories.WithTooltip

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-icon` | enum | `boolean`, `none` | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"data-icon": "boolean",
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
	"aria-describedby": "example",
}
```


## Eksempel i templ
- **Element:** `span`
- **Templ:** `Tag`
- **Bruk:** `@Tag(templ.Attributes{}) { ... }`

```templ
@Tag(templ.Attributes{
	"data-icon": "boolean",
	"aria-busy": "true",
	"aria-pressed": "true",
}) {
	...
}
```
