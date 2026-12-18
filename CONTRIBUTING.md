# Contributing

Issues and pull requests are welcome. The useful ones right now are source corrections, attribution, and review of [docs/skill.md](docs/skill.md).

## Deck files

- Leave `decks/christmas-journey/Christmas_Journey_15_Stops_v15_Professional_Layout_Final.pptx` unchanged once it is published.
- A new cut is a new file in that folder, a new entry in `deck.yml`, and a line in `CHANGELOG.md`.
- GitHub rejects a file at 100MB. This deck is already about 91MB. If the next file is heavier, attach it to a GitHub Release and put the URL in `deck.yml` instead of committing the bytes.
- Office lock files (`~$*`) do not belong in the repository.

## Pictures and wording

- Do not add a photograph, scan, or illustration unless you can say where it came from.
- Add or correct a row in `ATTRIBUTION.md` in the same change as the deck.
- Do not present a third-party image as covered by CC BY 4.0. See `NOTICE`.

## The skill

- Do not add `.cursor/skills/**/SKILL.md` until the checks in [docs/skill.md](docs/skill.md) are true.
- Discussion of the contract belongs in that file, or in an issue using the skill template.
- When the skill lands, license that directory under MIT and say so next to `SKILL.md`.

## Reporting

Use the issue templates. Questions about a missing credit, a wrong date, or a picture you recognize are in scope.
