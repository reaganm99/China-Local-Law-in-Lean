import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会法制工作委员会应当采取座谈会、论证会、听证会等多种形式，征求和听取人大代表和社会各界的意见。
核对同一事项的多项行动记录
-/
def check_79f67560119f_41 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会法制工作委员会应当", ["采取座谈会、论证会、听证会等多种形式", "征求和听取人大代表和社会各界的意见"]⟩
theorem rule_79f67560119f_41 (e : Evidence) :
    (review check_79f67560119f_41 e = .supported ↔
      check_79f67560119f_41.actions ≠ [] ∧ e.scope check_79f67560119f_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_79f67560119f_41.actions, e.action s = .yes) ∧
    (review check_79f67560119f_41 e = .gap ↔
      check_79f67560119f_41.actions ≠ [] ∧ e.scope check_79f67560119f_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_79f67560119f_41.actions, e.action s = .no) :=
  outcomes check_79f67560119f_41 e
example : tests check_79f67560119f_41 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
