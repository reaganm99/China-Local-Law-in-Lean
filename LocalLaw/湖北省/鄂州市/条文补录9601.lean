import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第五条（节选）　立法应当深入开展调查研究，广泛听取意见，保障人民通过多种途径参与立法活动。
核对同一事项的多项行动记录
-/
def check_0e62c40738f6_5 : Rule :=
  ⟨"立法应当", ["深入开展调查研究", "广泛听取意见", "保障人民通过多种途径参与立法活动"]⟩
theorem rule_0e62c40738f6_5 (e : Evidence) :
    (review check_0e62c40738f6_5 e = .supported ↔
      check_0e62c40738f6_5.actions ≠ [] ∧ e.scope check_0e62c40738f6_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0e62c40738f6_5.actions, e.action s = .yes) ∧
    (review check_0e62c40738f6_5 e = .gap ↔
      check_0e62c40738f6_5.actions ≠ [] ∧ e.scope check_0e62c40738f6_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0e62c40738f6_5.actions, e.action s = .no) :=
  outcomes check_0e62c40738f6_5 e
example : tests check_0e62c40738f6_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
