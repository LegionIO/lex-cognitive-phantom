# lex-cognitive-phantom

**Level 3 Leaf Documentation**
- **Parent**: `/Users/miverso2/rubymine/legion/extensions-agentic/CLAUDE.md`

## Purpose

Phantom limb metaphor for removed cognitive capabilities. When a capability (tool, permission, access, skill, memory, context, etc.) is removed from the agent, a `PhantomLimb` is created representing the lingering ghost signal. Intensity decays over time; incoming stimuli that match the phantom's capability type trigger the phantom and slightly boost intensity. States progress from `acute` → `adapting` → `residual` → `resolved` as intensity decays.

## Gem Info

- **Gem name**: `lex-cognitive-phantom`
- **Module**: `Legion::Extensions::CognitivePhantom`
- **Version**: `0.1.0`
- **Ruby**: `>= 3.4`
- **License**: MIT

## File Structure

```
lib/legion/extensions/cognitive_phantom/
  version.rb
  client.rb
  helpers/
    constants.rb
    phantom_limb.rb
  runners/
    cognitive_phantom.rb
```

## Key Constants

| Constant | Value | Purpose |
|---|---|---|
| `MAX_PHANTOMS` | `100` | Per-engine phantom capacity |
| `INITIAL_INTENSITY` | `0.8` | Intensity when a phantom is first created |
| `INTENSITY_DECAY` | `0.05` | Per-cycle intensity decay |
| `MIN_INTENSITY` | `0.01` | Below this intensity, phantom is resolved |
| `PHANTOM_STATES` | `%i[acute adapting residual resolved]` | Lifecycle states |
| `TRIGGER_TYPES` | symbol array | Valid trigger categories (e.g., `:stimulus_match`, `:context_reminder`) |
| `STATE_THRESHOLDS` | hash | Intensity thresholds per state |
| `PHANTOM_LABELS` | range hash | Phantom intensity labels |

## Helpers

### `Helpers::PhantomLimb`
Individual phantom record. Has `id`, `capability_type`, `domain`, `content`, `intensity`, `signals` (array of `PhantomSignal`), `trigger_count`, and `resolved_at`.

- `trigger!(stimulus)` — classifies trigger type from stimulus, boosts intensity by 5% of remaining headroom, creates `PhantomSignal` record
- `decay!` — reduces intensity by `INTENSITY_DECAY`; sets `resolved_at` if intensity drops to `MIN_INTENSITY`
- `adapt!` — applies 2.5× decay rate (accelerated adaptation)
- `resolved?` — intensity <= `MIN_INTENSITY`
- `state` — returns `:acute` (>= 0.6), `:adapting` (>= 0.3), `:residual` (> MIN), or `:resolved`
- `intensity` — current signal intensity

### `PhantomSignal` (inline value object)
Immutable record of a trigger event: `trigger_type`, `stimulus`, and `occurred_at`.

## Runners

Module: `Runners::CognitivePhantom`

| Runner Method | Description |
|---|---|
| `register_removal(capability_type:, domain:, content:)` | Register a removed capability as a phantom |
| `process_stimulus(phantom_id:, stimulus:)` | Process incoming stimulus against phantom |
| `acknowledge_phantom(phantom_id:)` | Apply accelerated adaptation (adapt!) |
| `phantom_status` | Aggregate phantom report |
| `decay_all` | Apply standard decay to all phantoms; prune resolved ones |

All runners return `{success: true/false, ...}` hashes.

## Integration Points

- `lex-extinction` level 1/2 operations: when capabilities are removed by an extinction protocol, register them as phantoms
- `lex-tick` `action_selection`: check for triggered phantoms before executing actions that require the removed capability
- `lex-emotion`: acute phantoms contribute negative valence; resolved phantoms are a positive signal
- `lex-identity`: phantom signals reflect behavioral pattern disruption — high trigger count phantoms affect behavioral fingerprint

## Development Notes

- `Client` instantiates `@phantom_engine = Helpers::PhantomEngine.new`
- `trigger!` boost is small (5% of headroom) to prevent re-escalation to acute state from residual
- `adapt!` applies 2.5× decay — allows the agent to explicitly accelerate acceptance of capability loss
- `decay_all` removes resolved phantoms from memory (garbage collection)
- `INITIAL_INTENSITY = 0.8` models the immediate strong signal when something important is removed; starting intensity below `PHANTOM_STATES` `:acute` threshold (0.6) would bypass the acute state
