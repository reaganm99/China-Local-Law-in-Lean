import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十五条（节选）　学校、幼儿园、托儿所的校车应当配备除驾驶员以外的随车管理人员，保障未成年人安全。
核对同一事项的多项行动记录
-/
def check_a2efe1393b67_25 : Rule :=
  ⟨"学校、幼儿园、托儿所的校车应当", ["配备除驾驶员以外的随车管理人员", "保障未成年人安全"]⟩
theorem rule_a2efe1393b67_25 (e : Evidence) :
    (review check_a2efe1393b67_25 e = .supported ↔
      check_a2efe1393b67_25.actions ≠ [] ∧ e.scope check_a2efe1393b67_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a2efe1393b67_25.actions, e.action s = .yes) ∧
    (review check_a2efe1393b67_25 e = .gap ↔
      check_a2efe1393b67_25.actions ≠ [] ∧ e.scope check_a2efe1393b67_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a2efe1393b67_25.actions, e.action s = .no) :=
  outcomes check_a2efe1393b67_25 e
example : tests check_a2efe1393b67_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
