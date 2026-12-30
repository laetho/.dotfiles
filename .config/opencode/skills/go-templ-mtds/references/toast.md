# Toast

Toasts gir korte oppdateringer om status.

## Kode
- **Javascript:** Kall `toast(content: string, options)` fra `@mattilsynet/design`
- **HTML:** Bruk klassen `toast` på `<dialog open data-timeout="milliseconds:  | false">`
Example: stories.Default

## Skikk og bruk
Dokumentet er lagret
Helsesertifikat-til-Storbritannia123.pdf har blitt lastet ned på din datamaskin. Husk å signere dokumentet og send det til mottaker i løpet av en uke.

## Automatisk lukking
- Toast skjules automatisk etter 3000 millisekunder nedtelling
- Hvis brukeren holder musepekeren over toasten, pauses den automatiske nedtellingen
- Du kan endre antall millisekunder, eller sette `false` får å gjøre toasten permanent
Example: stories.WithNoTimeout

## Programatisk oppdatering
- Funksjonen `toast()` returner en `id` som kan brukes for oppdateringer
Example: stories.WithUpdates

## Lasting / Promise
- Funksjonen `toast.promise()` kan brukes for å vise lasting, suksess og feil
Example: stories.WithPromise

## Lukkekryss
- Lukkekryss tegnes automatisk
- Bruk `command="close" commandfor="TOAST-ID"` en button inni for egendefinert lukke-knapp
Example: stories.WithCustomClose

## Farger
- Støtter `main | info | success | warning | danger | neutral` (hvor `main` er default)
Example: stories.Colors

## Eksempel i templ
- **Element:** `dialog`
- **Templ:** `Toast`
- **Bruk:** `@Toast(templ.Attributes{}) { ... }`

```templ
@Toast {
	...
}
```
