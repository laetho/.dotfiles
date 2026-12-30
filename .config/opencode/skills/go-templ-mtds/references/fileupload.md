# Fileupload (Eksperimentell)

## Kode
- Legg klassen `fileupload` på `<label>` rundt `<input type="file">`
- Du kan selv knytte til funkjonalitet med JavaScript
Example: stories.Default

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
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
- **Element:** `label`
- **Templ:** `Fileupload`
- **Bruk:** `@Fileupload(templ.Attributes{}) { ... }`

```templ
@Fileupload(templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
}) {
	...
}
```
