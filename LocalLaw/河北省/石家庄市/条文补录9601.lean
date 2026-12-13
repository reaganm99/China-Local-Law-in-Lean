import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第二十三条（节选）　加强对青年人才的培养支持，在各类研究资助计划中设立青年专项，重大科技项目申报应当提高科研团队中的青年人才比例，促进青年人才成长。
核对同一事项的多项行动记录
-/
def check_39923fbda589_23 : Rule :=
  ⟨"加强对青年人才的培养支持，在各类研究资助计划中设立青年专项，重大科技项目申报应当", ["提高科研团队中的青年人才比例", "促进青年人才成长"]⟩
theorem rule_39923fbda589_23 (e : Evidence) :
    (review check_39923fbda589_23 e = .supported ↔
      check_39923fbda589_23.actions ≠ [] ∧ e.scope check_39923fbda589_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_39923fbda589_23.actions, e.action s = .yes) ∧
    (review check_39923fbda589_23 e = .gap ↔
      check_39923fbda589_23.actions ≠ [] ∧ e.scope check_39923fbda589_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_39923fbda589_23.actions, e.action s = .no) :=
  outcomes check_39923fbda589_23 e
example : tests check_39923fbda589_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第四条（节选）　公园事业发展应当坚持以人民为中心，遵循政府主导、公众参与、规划引领、彰显特色、科学管理、规范服务、开放共享的原则。
核对同一事项的多项行动记录
-/
def check_89b2e074d9b3_4 : Rule :=
  ⟨"公园事业发展应当", ["坚持以人民为中心", "遵循政府主导、公众参与、规划引领、彰显特色、科学管理、规范服务、开放共享的原则"]⟩
theorem rule_89b2e074d9b3_4 (e : Evidence) :
    (review check_89b2e074d9b3_4 e = .supported ↔
      check_89b2e074d9b3_4.actions ≠ [] ∧ e.scope check_89b2e074d9b3_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89b2e074d9b3_4.actions, e.action s = .yes) ∧
    (review check_89b2e074d9b3_4 e = .gap ↔
      check_89b2e074d9b3_4.actions ≠ [] ∧ e.scope check_89b2e074d9b3_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89b2e074d9b3_4.actions, e.action s = .no) :=
  outcomes check_89b2e074d9b3_4 e
example : tests check_89b2e074d9b3_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
