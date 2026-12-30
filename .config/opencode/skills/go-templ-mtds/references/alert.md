# Alert

Alert tiltrekker brukerens oppmerksomhet til viktige opplysninger og varsler. Komponenten har flere varianter du kan bruke for å tilpasse den til budskapet i varselet.

## Kode
- Bruk `<div role="alert">` ved kritiske feil og `<output>` ved andre varsel
Example: stories.Default

## Skikk og bruk
Det er lange køer for å bestille pass om dagen, det kan være lurt å bestille i god tid før du skal reise.
For å ivareta en helhetlig oppfølging av innbyggere som mottar flere typer offentlige tjenester,
har vi opprettet et eget koordinerende team som inkluderer representanter fra helse, sosial, NAV og teknisk etat.
Hensikten er å etablere et samlet kontaktpunkt for brukere med sammensatte behov,
slik at de slipper å navigere mellom ulike kontorer og etater på egen hånd.
I praksis betyr dette at en brukers sak kan drøftes i fellesmøter der alle relevante fagpersoner er til stede,
noe som gir bedre informasjonsflyt og mer tilpassede løsninger.
Et typisk eksempel kan være en person med nedsatt funksjonsevne og mangelfull boligtilpasning,
som samtidig har behov for sosialhjelp og helsetjenester.
Tidligere ville vedkommende måtte oppsøke NAV for økonomisk støtte,
eget kontor for ergoterapi og enda en avdeling for kommunale boligtjenester.
Resultatet ble ofte ulike vedtak som ikke henger sammen, og tidkrevende oppfølging.

## Farger og ikon
- Bruk `data-color="info | success | warning | danger | neutral"`
Example: stories.Colors

## Størrelser
- Bruk `data-size="sm | md | lg"`
Example: stories.Sizes

## Med tittel
- Legg `h2`, `h3` eller `h4` som første element
Example: stories.WithTitle

## Med lukkeknapp
- Legg en tom `<button type="button" aria-label="Lukk">` som siste element
Example: stories.WithClose

## Med knapper
- Legg en `flex` med knapper inni
- Det er valgfritt om første knapp skal være `primary` eller `secondary`
Example: stories.WithButtons

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-color` | enum | `danger`, `info`, `neutral`, `success`, `warning` | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"data-color": "danger",
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
	"aria-describedby": "example",
}
```


## Eksempel i templ
- **Element:** `output`
- **Templ:** `Alert`
- **Bruk:** `@Alert(templ.Attributes{}) { ... }`

```templ
@Alert(templ.Attributes{
	"data-color": "danger",
	"aria-busy": "true",
	"aria-pressed": "true",
}) {
	...
}
```
