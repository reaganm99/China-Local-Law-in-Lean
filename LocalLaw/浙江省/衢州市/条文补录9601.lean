import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第三条（节选）　残疾人社会服务工作应当坚持中国共产党的领导，遵循政府主导、社会参与、家庭支持、多元供给的原则。
核对同一事项的多项行动记录
-/
def check_fd92070b0ad0_3 : Rule :=
  ⟨"残疾人社会服务工作应当", ["坚持中国共产党的领导", "遵循政府主导、社会参与、家庭支持、多元供给的原则"]⟩
theorem rule_fd92070b0ad0_3 (e : Evidence) :
    (review check_fd92070b0ad0_3 e = .supported ↔
      check_fd92070b0ad0_3.actions ≠ [] ∧ e.scope check_fd92070b0ad0_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fd92070b0ad0_3.actions, e.action s = .yes) ∧
    (review check_fd92070b0ad0_3 e = .gap ↔
      check_fd92070b0ad0_3.actions ≠ [] ∧ e.scope check_fd92070b0ad0_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fd92070b0ad0_3.actions, e.action s = .no) :=
  outcomes check_fd92070b0ad0_3 e
example : tests check_fd92070b0ad0_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
