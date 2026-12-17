"""Post 3: a check that selects by metadata mark never sees an element whose mark was forgotten.

needs_seen_by_mark(): the needs a mark-based check would judge.
unmarked_needs():     the second net, every element whose ID starts with `N-` must carry @stakeholderNeed."""
import model_checks as mc
import syside

def _marks(r):
    return {t.name for m in mc._all(r.metadata) for t in mc._all(m.types)}

def needs_seen_by_mark(model):
    return sorted(r.name for r in model.nodes(syside.RequirementDefinition) if "stakeholderNeed" in _marks(r))

def unmarked_needs(model):
    return [f"{r.name} ({r.short_name}) has an N- ID but no @stakeholderNeed mark"
            for r in model.nodes(syside.RequirementDefinition)
            if (r.short_name or "").startswith("N-") and "stakeholderNeed" not in _marks(r)]
