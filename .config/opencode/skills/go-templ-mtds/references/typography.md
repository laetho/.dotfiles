# Typography

Vi bruker vår egen open source font Mattilsynet Sans i alle løsninger. God og lesbar typografi er et viktig virkemiddel både når vi skal ivareta Mattilsynets identitet og når vi bygger brukervennlige løsninger.

## Text
- All tekst er automatisk satt til Figmas text style `text/default`
- Bruk klassen `ingress` for introtekster og <button type="button" data-popover="inline" popoverTarget="styles">`styles.muted`</button> eller `<small>` elementet for mindre tekst
- Tekststørrelser påvirkes av `data-size` (`mode: size` i Figma), og av teknikken [fluid typography](https://utopia.fyi/blog/designing-with-fluid-type-scales) som gradvis skalerer font ned et nivå basert på skjermbredde.
Example: stories.Default

## Heading
- Bruk klassen `styles.heading` på `<h[1-6]>` eller `<Heading as="h[1-6]">` komponenten
- Bruk `data-size="2xs | xs | sm | md | lg | xl | 2xl"`
- Bruk `data-justify="start | center | end"` for å endre tekstjustering

> **Merk:** `data-size` endrer kun størrelse - ikke semantisk overskriftsnivå. Benytt alltid korrekt HTML `<h[1-6]>` eller `as="h[1-6]"` for [god universell utforming &rarr;](https://www.uutilsynet.no/veiledning/246-overskrifter-og-ledetekster/1253)

Example: stories.HeadingStory

## Prose
- Bruk klassen `prose` på typisk `div` eller annen container som har prosa/skjema/typografisk innhold
- `Prose` styler direkte barn med typografisk justert margin over og under for god lesbarhet
- Bruk `data-justify="start | center | end"` for å endre tekstjustering

## Info
- Bruk `info` rundt ledetekst+verdi, ikon+verdi eller kun verdi for enkelt, responsivt oppsett
- Bruk `<strong>` som direkte barn, rundt ledetekst eller verdi
- Bruk `<span data-nowrap>` som direkte barn for å å tvinge tekst på én linje
- Bruk `data-size="sm | md | lg"` for å endre størrelse
- Bruk `data-variant="circle"` for å få sirkel rundt ikonet
- Bruk `data-color="success | warning | danger"` på sirkevariant for å endre farge
- Kan også brukes rundt andre elementer for å lage informasjonsoppsett
Example: stories.InfoStory

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-justify` | enum | `center`, `start` | optional | - |
| `data-size` | any | - | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"data-justify": "center",
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
	"aria-describedby": "example",
}
```


## Eksempel i templ
- **Element:** `div`
- **Templ:** `Typography`
- **Bruk:** `@Typography(templ.Attributes{}) { ... }`

```templ
@Typography(templ.Attributes{
	"data-justify": "center",
	"aria-busy": "true",
	"aria-pressed": "true",
}) {
	...
}
```
