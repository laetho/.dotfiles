# Chip

Chip er små, interaktive komponenter som lar brukerne styre hvordan de vil se innhold. For eksempel kan de brukes til å filtrere kategorier i et søkeresultat og vise hvilke filtere som er aktive.

## Kode
- Bruk klassen `chip` på `<label>`
- Legg en `<input type="radio">` med klassen `input`
Example: stories.Radio

## Sizes
- Bruk `data-size="sm | md | lg"`
Example: stories.Sizes

## Checkbox
- Bruk `type="checkbox"` i stedet for `type="radio"`
Example: stories.Checkbox

## Removable
- Bruk `data-removable` for å få lukke-kryss
Example: stories.Removable

## Innhold på en linje
- Bruk `<span data-nowrap>` rundt tekst dersom du ønsker å tvinge tekst til en linje
Example: stories.Nowrap

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-removable` | boolean | - | optional | - |
| `href` | any | - | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"data-removable": "true",
	"aria-current": "example",
	"aria-describedby": "example",
}
```


## Eksempel i templ
- **Element:** `label`
- **Templ:** `Chip`
- **Bruk:** `@Chip(templ.Attributes{}) { ... }`

```templ
@Chip(templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"data-removable": "true",
}) {
	...
}
```
