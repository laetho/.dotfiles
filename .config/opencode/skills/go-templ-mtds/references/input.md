# Input

Input er et skjemaelement for å samle inn brukerdata. Det tilbyr grunnleggende funksjonalitet og er ideell når du trenger full kontroll over komponentens oppsett og validering, noe som gjør det ideelt for bygging av spesialtilpassede elementer.

## Kode
- Legg klassen `input` på `<input>`, `<select>` eller `<textarea>`
- Input `type="radio"`, `type="checkbox"` og `role="switch"`  er også støttet
- Bruk [field](?path=/docs/designsystem-field--docs) for automatisk kobling mot `<label>` eller `aria-label` på `input` for skjult label
Example: stories.Default

## Skikk og bruk
### Tekstfelt







### Switch

### Radio

### Select

## Typer
- Bruk `<select>`, `<textarea>` eller `<input type="text | checkbox | radio | email | number | password | radio | search | tel | url">`
- Kombiner `type="checkbox" role="switch"` for å få bryter-design
Example: stories.Types

## Størrelser
- Bruk `data-size="sm | md | lg"`
- Bruk `size="number"` for å sette en bredde som indikere antall tegn
Example: stories.Sizes

## Read only
- Legg på attributt `readonly`
- Husk også `disabled` dersom du legger `readonly` på `type="checkbox"` eller `type="radio"`, siden disse ikke stoppes automatisk av nettleseren
- **Merk:** `readonly disabled` felter ikke sendes inn som skjemadata i verken `<form>` eller `FormData`
Example: stories.ReadOnly

## Disabled
- Legg på attributt `disabled`
Example: stories.Disabled

## Indeterminate
- Legg på attributt `data-indeterminate` på `type="checkbox"` for å indikere en tilstand som er verken av eller på, f.eks
Example: stories.Indeterminate

## Søk
- Bruk `type="search"`
- Bruk `data-icon="none"` dersom du ønsker å skjule forstørrelsesglass-ikonet
Example: stories.TypeSearch

## Datovelger
- Bruk `type="date"`
Example: stories.TypeDate

## Tall
- Øker taller inkrementelt (f.eks. et antall av noe)? Bruk `type="number"`
- Skal tallet ikke øke (f.eks. referansenummer, fødselsnummer, etc.)? Bruk `type="text" inputmode="numeric"`
- Nysgjerrig? [Les mer om input og tall på GOV.uk](https://technology.blog.gov.uk/2020/02/24/why-the-gov-uk-design-system-team-changed-the-input-type-for-numbers/)
Example: stories.TypeNumber

## Variant Inline (Eksperimentell)
- Bruk `data-variant="inline"` på `input`, `select` eller `textarea` for subtil fremtoning
Example: stories.VariantInline

## Eksempel i templ
- **Element:** `input`
- **Templ:** `Input`
- **Bruk:** `@Input(templ.Attributes{}) { ... }`

```templ
@Input {
	...
}
```
