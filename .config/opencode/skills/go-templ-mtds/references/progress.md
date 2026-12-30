# Progress

Indikerer status på en prosess. Den kan være definert med verdier fra start til slutt eller ubestemt. Progress går i loop når den er ubestemt.

## Kode
- Legg klassen `progress` på `<u-progress>`
- Sett numerisk verdi i attributtene `value` og `max`


[u-progress](https://u-elements.github.io/u-elements/elements/u-progress) er en del av prosjektet [u-elements](https://u-elements.github.io/u-elements)
som sikrer universell utforming. Dette lastes automatisk når du bruker `@mattilsynet/design`.
Du kan benytte native tilhørende [HTMLProgressElement](https://developer.mozilla.org/en-US/docs/Web/API/HTMLProgressElement) interface ved behov.
Example: stories.Default

## Størrelser
- Bruk `data-size="sm | md | lg"`
Example: stories.Sizes

## Farger
- Bruk `data-size="main | neutral | success | info | warning | danger"`
Example: stories.Colors

## Uten synlig label
- Bruk `aria-label` istedefor `<label>` for å visuelt skjult label
Example: stories.WithoutVisibleLabel

## Ubestemt
- Uten `value` blir `progress` ubestemt
Example: stories.Indeterminate

## Eksempel i templ
- **Element:** `u-progress`
- **Templ:** `Progress`
- **Bruk:** `@Progress(templ.Attributes{}) { ... }`

```templ
@Progress {
	...
}
```
