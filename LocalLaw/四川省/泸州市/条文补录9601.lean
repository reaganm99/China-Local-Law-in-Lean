import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_27c17fb32b75_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_27c17fb32b75_4 (e : Evidence) :
    (review check_27c17fb32b75_4 e = .supported ↔
      check_27c17fb32b75_4.actions ≠ [] ∧ e.scope check_27c17fb32b75_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_27c17fb32b75_4.actions, e.action s = .yes) ∧
    (review check_27c17fb32b75_4 e = .gap ↔
      check_27c17fb32b75_4.actions ≠ [] ∧ e.scope check_27c17fb32b75_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_27c17fb32b75_4.actions, e.action s = .no) :=
  outcomes check_27c17fb32b75_4 e
example : tests check_27c17fb32b75_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第十二条（节选）　业主委员会应当建立接待工作制度，接受业主、物业使用人的咨询、投诉和监督。
核对同一事项的多项行动记录
-/
def check_a28ed77b1bf1_12 : Rule :=
  ⟨"业主委员会应当", ["建立接待工作制度", "接受业主、物业使用人的咨询、投诉和监督"]⟩
theorem rule_a28ed77b1bf1_12 (e : Evidence) :
    (review check_a28ed77b1bf1_12 e = .supported ↔
      check_a28ed77b1bf1_12.actions ≠ [] ∧ e.scope check_a28ed77b1bf1_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a28ed77b1bf1_12.actions, e.action s = .yes) ∧
    (review check_a28ed77b1bf1_12 e = .gap ↔
      check_a28ed77b1bf1_12.actions ≠ [] ∧ e.scope check_a28ed77b1bf1_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a28ed77b1bf1_12.actions, e.action s = .no) :=
  outcomes check_a28ed77b1bf1_12 e
example : tests check_a28ed77b1bf1_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
