# Contributing to A Christmas Journey

Use the [slide index](../decks/christmas-journey/README.md) to identify the page. You can contribute without downloading the entire repository.

- [Report a correction](https://github.com/matthewquest/christmas-journey/issues/new?template=deck-correction.yml) with the slide number, the wording you suggest and a source when possible.
- [Identify an image](https://github.com/matthewquest/christmas-journey/issues/new?template=attribution.yml) with a link to the original, the creator and any known terms of use.
- For a documentation fix, edit the file on GitHub and open a pull request. Keep the [project homepage](../README.md) and slide index consistent.

## Publishing a revision

1. Preserve the published v15 file and its path. Save revisions under a new versioned filename.
2. Update the [manifest](../decks/christmas-journey/deck.yml), slide index, download links and [changelog](../CHANGELOG.md). For another large deck, use a GitHub Release asset and update the repository check to validate the new entry.
3. Run the slide show from the beginning in PowerPoint. Check the transitions, captions and final slide.
4. Document image sources and rights in [ATTRIBUTION.md](../ATTRIBUTION.md). Follow the [notice](../NOTICE) when adding media.
5. Run `ruby .github/check.rb` from the repository root with Ruby and `unzip` installed.

Please follow the [code of conduct](CODE_OF_CONDUCT.md).
