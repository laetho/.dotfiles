# Tabs

Tabs lar brukerne navigere mellom relaterte deler av innholdet, der én del vises om gangen. Dette er en effektiv måte å organisere og presentere relatert innhold på samme side.

## Kode
- Legg klassen `tabs` på elementet `<ds-tabs>`
- Bruk `aria-selected="true"` på fanen du ønsker skal være åpen når siden lastes
- Bruk `aria-disabled="true"` på faner som ikke skal være klikkbare


[ds-tabs](https://u-elements.github.io/u-elements/elements/ds-tabs) er en del av prosjektet [u-elements](https://u-elements.github.io/u-elements)
som sikrer universell utforming. Dette lastes automatisk når du bruker `@mattilsynet/design`.
Du kan også hente inn tilhørende HTMLElement interface ved behov:
```
UHTMLTabsElement,
UHTMLTabElement,
UHTMLTabListElement,
UHTMLTabPanelElement
```


Example: stories.Default

## Gjenbruke panel
- Bruk `aria-controls="panel-ID"` for å gjenbruke samme panel for flere faner
Example: stories.WithReusePanel

## Størrelser
- Bruk `data-size="sm | md | lg"`

Example: stories.Sizes

## Eksempel i templ
- **Element:** `ds-tabs`
- **Templ:** `Tabs`
- **Bruk:** `@Tabs(templ.Attributes{}) { ... }`

```templ
@Tabs {
	...
}
```
