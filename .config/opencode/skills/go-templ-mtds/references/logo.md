# Logo

Mattilsynet har logoer som er spesialutviklet for definerte bruksområder i våre digitale løsninger. Her finner du alle tilgjengelige varianter

## Kode
- Legg klassen `logo` på typisk `<h1>` eller `<a>`
- Teksten "Mattilsynet" blir automatisk lagt inn for skjermlesere
- Logo følger tekststørrelse og tekstfarge
- Ved lite plass blir tekst visuelt


Noen versjoner av [Autoprefixer](https://github.com/postcss/autoprefixer) er vell ivrig på å prefixe `mask`.
Det er dessverre lite å gjøre med i `@mattilsynet/design`, men du kan fikse dette igjen ved å sette:
```html
style="-webkit-mask-box-image: none"
```



Example: stories.Default

## App logo
- Applikasjonsnavn i Mattilsynet følger [språkrådets retningslinjer for statlige navn](https://sprakradet.no/stedsnavn-og-navn-pa-statsorgan/veiledning-om-valg-av-navn-i-staten/krav-til-og-rad-om-selve-navnet/)
- Legg appnavn inn i `logo` som tekst
- Applogo endrer automatisk favion
Example: stories.WithAppIcon

## App logo med teknisk miljø
- Bruk `data-color="orange | blue"` på `logo` for å få en distinkt fargeendring
- Bruk `data-env="MILJØNAVN"` for å indikere teknisk kjøremiljø
Example: stories.WithAppIconEnvironment

## Undermerke
- Legg tekst inn i `logo` for å lage et undermerke
- Bruk `<wbr />` dersom du ønsker at et ord skal kunne brekke i flere deler, eksempel: `Helse&shy;sertifikat`
Example: stories.WithSubbrand

## Undermerke på engelsk
- Logo blir engelsk dersom du setter `<html lang="en">`
Example: stories.WithSubbrandEnglish

## Favicon
- For å støtte dark mode og eldre Safari, bruker vi flere favicon-filer (<a href="/favicon.svg" download>svg</a>, <a href="/favicon.ico" download>ico</a> og <a href="/favicon-dark.ico" download>ico dark</a>)
- Disse er tilgjengelig via `@mattilsynet/design/favicon.[svg|ico]`
- **Merk:** App-logo endrer automatisk på favicon ([utenom i Safari som ikke støtter dette](https://bugs.webkit.org/show_bug.cgi?id=95979#c2))
```html
```

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-color` | enum | `danger`, `info` | optional | - |
| `data-env` | enum | `null`, `string` | optional | - |
| `href` | any | - | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"data-color": "danger",
	"data-env": "null",
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
}
```


## Eksempel i templ
- **Element:** `a`
- **Templ:** `Logo`
- **Bruk:** `@Logo(templ.Attributes{}) { ... }`

```templ
@Logo(templ.Attributes{
	"data-color": "danger",
	"data-env": "null",
	"aria-busy": "true",
}) {
	...
}
```
