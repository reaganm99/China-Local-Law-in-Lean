import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第三条（节选）　城市绿化应当突出山城风貌，坚持生态优先、以人为本、政府主导、公众参与、因地制宜、科学规划、建管并重的原则。
核对同一事项的多项行动记录
-/
def check_61063d1d4b35_3 : Rule :=
  ⟨"城市绿化应当", ["突出山城风貌", "坚持生态优先、以人为本、政府主导、公众参与、因地制宜、科学规划、建管并重的原则"]⟩
theorem rule_61063d1d4b35_3 (e : Evidence) :
    (review check_61063d1d4b35_3 e = .supported ↔
      check_61063d1d4b35_3.actions ≠ [] ∧ e.scope check_61063d1d4b35_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_61063d1d4b35_3.actions, e.action s = .yes) ∧
    (review check_61063d1d4b35_3 e = .gap ↔
      check_61063d1d4b35_3.actions ≠ [] ∧ e.scope check_61063d1d4b35_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_61063d1d4b35_3.actions, e.action s = .no) :=
  outcomes check_61063d1d4b35_3 e
example : tests check_61063d1d4b35_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
