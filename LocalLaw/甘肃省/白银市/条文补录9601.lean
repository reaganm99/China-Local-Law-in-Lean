import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第十九条（节选）　永泰城址保护区划内文物本体、遗迹遗存以及附属设施的加固、修缮和养护，应当坚持不改变文物原状和最小干预的原则，保持原有格局和历史风貌。
核对同一事项的多项行动记录
-/
def check_375f46d7720c_19 : Rule :=
  ⟨"永泰城址保护区划内文物本体、遗迹遗存以及附属设施的加固、修缮和养护，应当", ["坚持不改变文物原状和最小干预的原则", "保持原有格局和历史风貌"]⟩
theorem rule_375f46d7720c_19 (e : Evidence) :
    (review check_375f46d7720c_19 e = .supported ↔
      check_375f46d7720c_19.actions ≠ [] ∧ e.scope check_375f46d7720c_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_375f46d7720c_19.actions, e.action s = .yes) ∧
    (review check_375f46d7720c_19 e = .gap ↔
      check_375f46d7720c_19.actions ≠ [] ∧ e.scope check_375f46d7720c_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_375f46d7720c_19.actions, e.action s = .no) :=
  outcomes check_375f46d7720c_19 e
example : tests check_375f46d7720c_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
