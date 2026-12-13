import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_6a796ffe9ec2_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_6a796ffe9ec2_4 (e : Evidence) :
    (review check_6a796ffe9ec2_4 e = .supported ↔
      check_6a796ffe9ec2_4.actions ≠ [] ∧ e.scope check_6a796ffe9ec2_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6a796ffe9ec2_4.actions, e.action s = .yes) ∧
    (review check_6a796ffe9ec2_4 e = .gap ↔
      check_6a796ffe9ec2_4.actions ≠ [] ∧ e.scope check_6a796ffe9ec2_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6a796ffe9ec2_4.actions, e.action s = .no) :=
  outcomes check_6a796ffe9ec2_4 e
example : tests check_6a796ffe9ec2_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府负责、社会协同、公众参与的原则，建立健全法治与德治、倡导与约束、自律与他律相结合的长效工作机制。
核对同一事项的多项行动记录
-/
def check_b9cd9e1204d7_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持党委领导、政府负责、社会协同、公众参与的原则", "建立健全法治与德治、倡导与约束、自律与他律相结合的长效工作机制"]⟩
theorem rule_b9cd9e1204d7_3 (e : Evidence) :
    (review check_b9cd9e1204d7_3 e = .supported ↔
      check_b9cd9e1204d7_3.actions ≠ [] ∧ e.scope check_b9cd9e1204d7_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b9cd9e1204d7_3.actions, e.action s = .yes) ∧
    (review check_b9cd9e1204d7_3 e = .gap ↔
      check_b9cd9e1204d7_3.actions ≠ [] ∧ e.scope check_b9cd9e1204d7_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b9cd9e1204d7_3.actions, e.action s = .no) :=
  outcomes check_b9cd9e1204d7_3 e
example : tests check_b9cd9e1204d7_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
