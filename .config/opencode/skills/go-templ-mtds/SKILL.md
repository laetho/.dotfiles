---
name: go-templ-mtds
description: Use the Mattilsynet design system (mtds) component library for Go and templ. Trigger when writing or reviewing templ markup, choosing @Component usage, or applying mtds attributes and classes for alert, button, card, dialog, input, table, and other design-system components.
---

# go-templ-mtds

Templ component library for the Mattilsynet design system (MTDS).

## Overview

- Module: `github.com/Mattilsynet/gomtds`
- Package: `github.com/Mattilsynet/gomtds/pkg/gomtds`
- 37 components, one templ component each.
- Components take `templ.Attributes`; content goes between `{ ... }`.
- Source of truth is CUE in `cues/components/`. Generated files in `pkg/gomtds/` must not be edited by hand.

## Getting started

```templ
package views

import (
	"github.com/a-h/templ"
	"github.com/Mattilsynet/gomtds/pkg/gomtds"
)

templ Page() {
	@gomtds.Button(templ.Attributes{
		"type":         "button",
		"data-variant": "primary",
	}) {
		Lagre
	}
}
```

- Attribute values are strings, including booleans (`"true"`).
- Set `type="button"` on buttons that do not submit a form.
- Use the element and attributes from the component reference; do not invent class names.

## Usage rules

1. Find the component in the index below.
2. Read `references/<component>.md` before using it; it lists attributes, allowed values, and templ examples.
3. Prefer component attributes over extra CSS classes. Add design-system classes only when composing custom markup.
4. Keep the documented element semantics (`button` vs `a`, `input` vs `textarea`).
5. Compose forms from `Field` + `Input`/`Textarea` + `Helptext` + `Validation` instead of hand-rolling labels and errors.
6. Demo-only story compositions are not part of this skill; compose components directly.

Component references follow the upstream documentation language (Norwegian by default).

## Components

| Component | Templ | Element | Reference |
| --- | --- | --- | --- |
| Alert | `Alert` | `output` | [references/alert.md](references/alert.md) |
| App | `App` | `div` | [references/app.md](references/app.md) |
| Atlas | `Atlas` | `mtds-atlas` | [references/atlas.md](references/atlas.md) |
| Avatar | `Avatar` | `span` | [references/avatar.md](references/avatar.md) |
| Badge | `Badge` | `span` | [references/badge.md](references/badge.md) |
| Breadcrumbs | `Breadcrumbs` | `ds-breadcrumbs` | [references/breadcrumbs.md](references/breadcrumbs.md) |
| Button | `Button` | `button` | [references/button.md](references/button.md) |
| Card | `Card` | `div` | [references/card.md](references/card.md) |
| Chart | `Chart` | `mtds-chart` | [references/chart.md](references/chart.md) |
| Chip | `Chip` | `label` | [references/chip.md](references/chip.md) |
| Details | `Details` | `details` | [references/details.md](references/details.md) |
| Dialog | `Dialog` | `dialog` | [references/dialog.md](references/dialog.md) |
| Divider | `Divider` | `hr` | [references/divider.md](references/divider.md) |
| Errorsummary | `Errorsummary` | `ds-error-summary` | [references/errorsummary.md](references/errorsummary.md) |
| Field | `Field` | `ds-field` | [references/field.md](references/field.md) |
| Fieldset | `Fieldset` | `fieldset` | [references/fieldset.md](references/fieldset.md) |
| Fileupload | `Fileupload` | `label` | [references/fileupload.md](references/fileupload.md) |
| Helptext | `Helptext` | `button` | [references/helptext.md](references/helptext.md) |
| Input | `Input` | `input` | [references/input.md](references/input.md) |
| Law | `Law` | `div` | [references/law.md](references/law.md) |
| Layout | `Layout` | `div` | [references/layout.md](references/layout.md) |
| Link | `Link` | `a` | [references/link.md](references/link.md) |
| Logo | `Logo` | `a` | [references/logo.md](references/logo.md) |
| Pagination | `Pagination` | `ds-pagination` | [references/pagination.md](references/pagination.md) |
| Popover | `Popover` | `div` | [references/popover.md](references/popover.md) |
| Print | `Print` | `section` | [references/print.md](references/print.md) |
| Progress | `Progress` | `u-progress` | [references/progress.md](references/progress.md) |
| Skeleton | `Skeleton` | `div` | [references/skeleton.md](references/skeleton.md) |
| Spinner | `Spinner` | `span` | [references/spinner.md](references/spinner.md) |
| Steps | `Steps` | `ol` | [references/steps.md](references/steps.md) |
| Table | `Table` | `table` | [references/table.md](references/table.md) |
| Tabs | `Tabs` | `ds-tabs` | [references/tabs.md](references/tabs.md) |
| Tag | `Tag` | `span` | [references/tag.md](references/tag.md) |
| Toast | `Toast` | `dialog` | [references/toast.md](references/toast.md) |
| Togglegroup | `Togglegroup` | `fieldset` | [references/togglegroup.md](references/togglegroup.md) |
| Typography | `Typography` | `div` | [references/typography.md](references/typography.md) |
| Validation | `Validation` | `div` | [references/validation.md](references/validation.md) |

## Regenerate

```sh
task skills
```

The generator lives in `cmd/gendocs` (`DOCS_EMIT_SKILL=true`). It reads `cues/components` and rewrites this file and `references/`.
