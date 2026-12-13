import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第四十四条（节选）　地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和人大代表等方面的意见。
核对同一事项的多项行动记录
-/
def check_07667c5b673a_44 : Rule :=
  ⟨"地方性法规案有关问题专业性较强，需要进行可行性评价的，应当", ["召开论证会", "听取有关专家、部门和人大代表等方面的意见"]⟩
theorem rule_07667c5b673a_44 (e : Evidence) :
    (review check_07667c5b673a_44 e = .supported ↔
      check_07667c5b673a_44.actions ≠ [] ∧ e.scope check_07667c5b673a_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_07667c5b673a_44.actions, e.action s = .yes) ∧
    (review check_07667c5b673a_44 e = .gap ↔
      check_07667c5b673a_44.actions ≠ [] ∧ e.scope check_07667c5b673a_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_07667c5b673a_44.actions, e.action s = .no) :=
  outcomes check_07667c5b673a_44 e
example : tests check_07667c5b673a_44 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
