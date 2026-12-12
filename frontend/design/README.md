# Design

The tokens and general rules are in `guides/frontend.md`. This product's specifics:

- **Builder:**
  - three columns: the question list (280 px), the editor (fluid), the live preview (40 %,
    collapsible);
  - question cards with a type icon in a coloured tile, a number and the title;
  - the selected card has an accent border.
- **Respondent forms (the theme):**
  - large type: question titles at 24–28 px, inputs at 20 px;
  - generous spacing;
  - one accent colour for buttons and selected choices;
  - choices as full-width bordered rows with letter keys (A, B, C) for keyboard users.
- **Theme safety:** custom colours are checked for contrast (4.5:1 for text, 3:1 for controls);
  low contrast shows a warning with a suggested fix.
- **Results:**
  - horizontal bar charts for choices (sorted by count, one hue);
  - an NPS stacked bar with three labelled segments;
  - rating distributions as small bar charts;
  - the funnel as descending bars with drop-off percentages written as text.
