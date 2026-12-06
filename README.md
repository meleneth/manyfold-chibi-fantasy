# Manyfold Chibi Fantasy

Modular heads, bodies, armor, clothing, weapons and shields with independent PNGs. The humanoid rig includes equipment sockets and five reusable animation clips, including the masked additive hit clip. The `chibi`, `gear_variants` and `hero_details` models preserve the authored part transforms and bind to that rig.

Add a `Manyfoldfile` to your project.

```ruby
source :chibi, git: "https://github.com/meleneth/manyfold-chibi-fantasy.git", ref: "main"
select "chibi:chibi"
```

Run `manyfold install` and commit `Manyfoldfile.lock`. Pass `MANIFEST "${CMAKE_CURRENT_SOURCE_DIR}/Manyfoldfile"` to `manyfold_add_library` with the `ANIMATION` option. Use `manyfold --manifest ManyfoldPackage.json check` from this repository to validate the complete package. See `ManyfoldPackage.json` for the export inventory and `LICENSE.md` and `PROVENANCE.md` for artwork terms and origins.
