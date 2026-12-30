# Link

Link er klikkbar tekst eller grafikk, som gjør det enkelt for brukerne å navigere til filer eller interne- og eksterne sider.

## Kode
- `<a>` får automatisk lenkestil
- Lenker burde alltid være `<a>` for å oppnå god universell utforming
- Bruk klassen `link` om du mot formodning trenger lenkestil på andre element
- **Mønster:** [Se mønster for merking av eksterne lenker](https://www.designsystemet.no/no/patterns/external-links)

Example: stories.Default

## Skikk og bruk
og direktorat som har som visjon å trygge framtiden for mennesker, dyr og
natur.





Skjemaet er ferdig utfylt. <a href="https://www.mattilsynet.no/">Trykk her for å sende inn</a>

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
- **Element:** `a`
- **Templ:** `Link`
- **Bruk:** `@Link(templ.Attributes{}) { ... }`

```templ
@Link(templ.Attributes{
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
}) {
	...
}
```
