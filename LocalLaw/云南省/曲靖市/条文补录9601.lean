import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十条（节选）　提请市人民代表大会及其常务委员会审议的地方性法规案，应当同时提交法规草案文本及说明，并提供条文注释和参阅资料。
核对同一事项的多项行动记录
-/
def check_79d7e9ae22cb_20 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会审议的地方性法规案，应当", ["同时提交法规草案文本及说明", "并提供条文注释和参阅资料"]⟩
theorem rule_79d7e9ae22cb_20 (e : Evidence) :
    (review check_79d7e9ae22cb_20 e = .supported ↔
      check_79d7e9ae22cb_20.actions ≠ [] ∧ e.scope check_79d7e9ae22cb_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_79d7e9ae22cb_20.actions, e.action s = .yes) ∧
    (review check_79d7e9ae22cb_20 e = .gap ↔
      check_79d7e9ae22cb_20.actions ≠ [] ∧ e.scope check_79d7e9ae22cb_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_79d7e9ae22cb_20.actions, e.action s = .no) :=
  outcomes check_79d7e9ae22cb_20 e
example : tests check_79d7e9ae22cb_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
