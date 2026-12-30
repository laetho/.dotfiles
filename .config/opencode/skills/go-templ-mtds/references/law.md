# Law (Eksperimentell)

Law gir visning og valg av lover og forskrifter fra Lovdata.

## Kode
- Legg klassen `law` på en `<div>` og fyll med HTML generert av `fixLawHtml()`
- Bruk `data-variant="view"` eller `data-variant="readonly"` dersom du ikke ønsker valg-knapper
- Du må selv hente [HTML via Lovdatas API](https://api.lovdata.no/), mens valg og parsing løses av hjelpefunksjonene `fixLawHtml`, `parseLawIds`, `setLawChecked`, `getLawChecked` og `toggleLawChecked` (støtter strukturer fra både Lovdatas betalte og gratis API). <button data-popover="inline" popoverTarget='pop-filenameHTML'>Vær obs på feil i feltet filenameHTML</button>
Lovdatas felt `filenameHTML` slutter noen ganger på `.html`, og noen ganger ikke. Sørg for at kall til `https://api.lovdata.no/v1/structuredRules/get/` alltid slutter på `.html`. Eksempel:
```js
```


```ts
fixLawHtml(html: string)
// Returns:
string
```
- Parser, renser og legger på valg-knapper i HTML fra Lovdata
- **Kan kjøre på:** Server og nettleser
```ts
parseLawIds(ids: string[], html: string)
// Returns:
id: string;        // Element ID
className: string; // From Lovdata
html: string;      // Outer HTML
label: string;     // Juridisk henvisning
path: [];          // Parent elements
url: string;       // Closest lovdata url
guideUrl: string;  // URL for mattilsynet.no-veiledning
```
- Parser en liste med IDer til et strukturert objekt, som blant annet inneholder juridisk henvisningstekst til bruk i vedtaksbrev osv.
- **Kan kjøre på:** Server og nettleser
```ts
setLawChecked(ids: string[], element: HTMLElement)
// Returns:
void
```
- Markerer valgte deler av regelverk i et `Law` element.
- **Kan kjøre på:** Kun nettleser
```ts
getLawChecked(element: HTMLElement)
// Returns:
string[]
```
- Hente valgte IDer.
- **Kan kjøre på:** Kun nettleser
```ts
toggleLawChecked(ids: string[], element: HTMLElement)
// Returns:
string[]
```
- Hente valgte IDer.
- **Kan kjøre på:** Kun nettleser

## Eksempel i templ
- **Element:** `div`
- **Templ:** `Law`
- **Bruk:** `@Law(templ.Attributes{}) { ... }`

```templ
@Law {
	...
}
```
