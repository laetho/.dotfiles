# Avatar

Avatar er en komponent som viser et bilde, initialer eller ikon for en person, enhet eller profil.

## Kode
Example: stories.Default

## Sizes
Example: stories.Sizes

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `href` | any | - | optional | - |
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
- **Element:** `span`
- **Templ:** `Avatar`
- **Bruk:** `@Avatar(templ.Attributes{}) { ... }`

```templ
@Avatar(templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
}) {
	...
}
```
