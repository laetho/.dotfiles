# Layout

Layoutkomponenten organiserer og strukturerer innhold. Du kan bruke Flex, Grid, eller Prose for å sikre riktig flyt og oppsett.

## Typer layout
- Bruk `flex` når du trenger forskjellige bredder på barna
- Bruk `grid` når du trenger samme bredde på alle barna, eller alle elementer skal ligge under hverandre
- Bruk [`prose`](?path=/story/designsystem-typography--prose) når du har tekstlig innhold som skal ha god typografisk rytme
- Husk at du kan nøste `flex` og `grid` sammen for å få det beste fra begge verdener


Det er fullt mulig å bruke Tailwind eller CSS. Det vi får med `flex` og `grid` er konsistent kode og luftbruk,
samt noen superpowers for responsivitet via vår egen `data-items` attributt.

## Flex
- Bruk `flex` når du trenger forskjellige bredder på barna
- Bruk heller `prose` eller `grid` når du skal ha <button type="button" data-popover="inline" popoverTarget="grid-stack">under hverandre</button>

Example: stories.FlexStory

## Grid
- Bruk `grid` når du trenger samme bredder på alle elementer
- Bruk `grid` *uten* `data-items` for å sette elementer under hverandre
Example: stories.GridStory

## Gap
- Bruk `data-gap="0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|18|22|26|30"` (`3` er default)
- Bruk `data-row-gap` eller `data-column-gap` for å individuellt gap i hver retning
Example: stories.Gap

## Center
- Bruk `data-center="sm | md | lg | xl | 2xl"` for å sentrere innholdet
- Elementet vil allid ha minimum `5vw` luft på venste og høyre side
- Vi bruker hovedsakelig `2xl` som hoved container for innhold

## Align
- `data-align="normal | start | center | end | stretch"` (`normal` er default) setter vertikal plassering med [align-items](https://developer.mozilla.org/en-US/docs/Web/CSS/align-items)
Example: stories.Align

## Justify
- `data-justify="start | center | end | space-between | space-around | space-evenly"` setter horisontal plassering med [justify-content](https://developer.mozilla.org/en-US/docs/Web/CSS/justify-content)
Example: stories.Justify

## AlignContent
- `data-align-content="start | center | end | space-between | space-around | space-evenly"` setter vertikal plassering over flere rader med [align-content](https://developer.mozilla.org/en-US/docs/Web/CSS/align-content)
Example: stories.AlignContent

## Break Card
- I rader av `Card` har vi ofte 1: tittel, 2: innhold og 3: valgfrie handlinger/tags
- Tittel og handlinger ønsker vi skal ligge for seg selv - ikke blandes med innholdet
- `Flex` støtter `data-break` for å forenkle et responsivt oppsett av `flex` med 3 barn
- Du må da sette `data-self` på tittel (påkrevd) og (valgfri) handlinger
- `Flex` vil brekke innholdet til egen rad når det er `40rem` bredt eller mindre, men du kan overstyre dette ved å sette f.eks. `style="--mtds-break: 50em"` på `Flex` eller hvilket som helst foreldre-element (f.eks. `Grid` som ligger rundt alle `Card` for å få likt brekkpunkt på alle rader).
- **Merk:** Firefox støtter ikke dynamisk `order` *enda*, så der vil handlingene ligge under innholdet på små skjermer.

```tsx
Bambus
Innholds-elementer her...
Action 1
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
| `data-align` | enum | `center`, `end`, `normal`, `start`, `stretch` | optional | - |
| `data-align-content` | any | - | optional | - |
| `data-center` | enum | `2xl`, `lg`, `md`, `sm`, `xl` | optional | - |
| `data-column-gap` | any | - | optional | - |
| `data-fixed` | boolean | - | optional | - |
| `data-gap` | enum | `GapOld`, `Sizes` | optional | - |
| `data-items` | any | - | optional | - |
| `data-justify` | any | - | optional | - |
| `data-nowrap` | boolean | - | optional | - |
| `data-row-gap` | any | - | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"data-align": "center",
	"data-center": "2xl",
	"data-gap": "GapOld",
	"aria-busy": "true",
	"aria-pressed": "true",
}
```


## Eksempel i templ
- **Element:** `div`
- **Templ:** `Layout`
- **Bruk:** `@Layout(templ.Attributes{}) { ... }`

```templ
@Layout(templ.Attributes{
	"data-align": "center",
	"data-center": "2xl",
	"data-gap": "GapOld",
}) {
	...
}
```
