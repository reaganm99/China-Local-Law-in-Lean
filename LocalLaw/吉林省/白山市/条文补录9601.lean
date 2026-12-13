import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十六条（节选）　村容村貌规划建设应当突出乡土特色和地域民族特点，保护文物古迹和传统村落、历史文化名村名镇和文物。
核对同一事项的多项行动记录
-/
def check_1b4b68a579c9_16 : Rule :=
  ⟨"村容村貌规划建设应当", ["突出乡土特色和地域民族特点", "保护文物古迹和传统村落、历史文化名村名镇和文物"]⟩
theorem rule_1b4b68a579c9_16 (e : Evidence) :
    (review check_1b4b68a579c9_16 e = .supported ↔
      check_1b4b68a579c9_16.actions ≠ [] ∧ e.scope check_1b4b68a579c9_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1b4b68a579c9_16.actions, e.action s = .yes) ∧
    (review check_1b4b68a579c9_16 e = .gap ↔
      check_1b4b68a579c9_16.actions ≠ [] ∧ e.scope check_1b4b68a579c9_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1b4b68a579c9_16.actions, e.action s = .no) :=
  outcomes check_1b4b68a579c9_16 e
example : tests check_1b4b68a579c9_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第三条（节选）　文明行为促进工作应当坚持以习近平新时代中国特色社会主义思想为指导，坚持法治与德治、教育与引导、奖励与惩戒相结合的原则。
核对同一事项的多项行动记录
-/
def check_bc323a212755_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "坚持法治与德治、教育与引导、奖励与惩戒相结合的原则"]⟩
theorem rule_bc323a212755_3 (e : Evidence) :
    (review check_bc323a212755_3 e = .supported ↔
      check_bc323a212755_3.actions ≠ [] ∧ e.scope check_bc323a212755_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bc323a212755_3.actions, e.action s = .yes) ∧
    (review check_bc323a212755_3 e = .gap ↔
      check_bc323a212755_3.actions ≠ [] ∧ e.scope check_bc323a212755_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bc323a212755_3.actions, e.action s = .no) :=
  outcomes check_bc323a212755_3 e
example : tests check_bc323a212755_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
