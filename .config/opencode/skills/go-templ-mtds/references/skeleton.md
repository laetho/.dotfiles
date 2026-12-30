# Skeleton

Skeleton brukes til å gi brukeren en midlertidig visuell tilbakemelding mens innholdet lastes eller behandles. Den er en enkel og minimalistisk versjon av det faktiske innholdet som skal vises.

## Kode
- Legg klassen `skeleton` på typisk `div` eller `span` (for tekst)
- Bruk `data-variant="rectangle | circle | text"`
- Bruk inline `style` for `width` og `height`
Example: stories.Default

## Sirkel
- Bruk `data-variant="circle"`
- Bruk inline `style` for `width` - height er automatisk lik width
Example: stories.Circle

## Tekst
- Bruk `data-variant="text"` på en `span`
- Innholdet bestemmer størrelsen på tekst-skeleton
Example: stories.Text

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
- **Templ:** `Skeleton`
- **Bruk:** `@Skeleton(templ.Attributes{}) { ... }`

```templ
@Skeleton(templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
}) {
	...
}
```
