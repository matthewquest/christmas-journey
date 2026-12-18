# Skill contract

Status: **not shipped**. Nothing in this repository should be loaded as an agent skill yet.

The v15 deck is the specimen the skill has to understand. The skill is the method for making and revising that kind of deck. Those are different artifacts, and only the deck exists today.

## Where it will live

When the behavior is real and has been tried on this deck, add:

```text
.cursor/skills/christmas-journey/SKILL.md
```

Follow the usual skill layout: `name` and `description` in the frontmatter, instructions in the body, and extra reference only if the body would otherwise get too long. Set `description` so the agent reaches for it when someone asks to make or revise an English Christmas-customs deck in this form.

Until that file exists, change this document, not a placeholder `SKILL.md`. A stub skill will be picked up and followed.

Also set `skill:` in [decks/christmas-journey/deck.yml](../decks/christmas-journey/deck.yml) to the skill name at the same time. It is `null` now.

License for that directory, once it exists: MIT. Say so in the skill folder. The deck remains under the scope in [NOTICE](../NOTICE).

## What it should do

- Build or revise an editable `.pptx` in the voice of v15: short English lines, one idea at a time, a place or a year attached to a picture.
- Take a brief: who it is for, which sections to include, and which sources the pictures come from.
- Treat the section list in `deck.yml` as the current content model, not as a script that every new deck must repeat in order.
- Leave third-party images credited. New media gets a row in `ATTRIBUTION.md` or in the deck’s own caption, with the rights left explicit.
- Record the result as a new deck version. Do not overwrite `v15`.

## What it should not do

- Invent dates, quotations, or image credits that are not in the source material.
- Claim that embedded photographs are CC BY 4.0.
- Copy v15’s file bytes and call that a new deck.
- Ship before someone has run it against the v15 specimen and written down what matched and what did not.

## Acceptance for the first version

The first `SKILL.md` is ready to merge when all of these are true:

1. An agent following only that skill can explain the v15 section list and the rule that a slide is not automatically one stop.
2. The same run can add or rewrite one section from a short brief without dropping captions off the pictures it keeps.
3. The output is an editable PowerPoint file, and the run notes which media is third-party.
4. The skill text does not include a second copy of the v15 script. The specimen stays in `decks/`.
