import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第三条（节选）　城镇容貌和环境卫生管理工作应当坚持以人为本，遵循统一领导、分级负责、公众参与、社会监督的原则，实行属地管理。
核对同一事项的多项行动记录
-/
def check_4142b0dcd456_3 : Rule :=
  ⟨"城镇容貌和环境卫生管理工作应当", ["坚持以人为本", "遵循统一领导、分级负责、公众参与、社会监督的原则", "实行属地管理"]⟩
theorem rule_4142b0dcd456_3 (e : Evidence) :
    (review check_4142b0dcd456_3 e = .supported ↔
      check_4142b0dcd456_3.actions ≠ [] ∧ e.scope check_4142b0dcd456_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4142b0dcd456_3.actions, e.action s = .yes) ∧
    (review check_4142b0dcd456_3 e = .gap ↔
      check_4142b0dcd456_3.actions ≠ [] ∧ e.scope check_4142b0dcd456_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4142b0dcd456_3.actions, e.action s = .no) :=
  outcomes check_4142b0dcd456_3 e
example : tests check_4142b0dcd456_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第三条（节选）　大气污染防治应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，建立政府主导、企业主体、行业监管、部门协同、公众参与的综合治理模式。
核对同一事项的多项行动记录
-/
def check_66b0fbec1776_3 : Rule :=
  ⟨"大气污染防治应当", ["坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", "建立政府主导、企业主体、行业监管、部门协同、公众参与的综合治理模式"]⟩
theorem rule_66b0fbec1776_3 (e : Evidence) :
    (review check_66b0fbec1776_3 e = .supported ↔
      check_66b0fbec1776_3.actions ≠ [] ∧ e.scope check_66b0fbec1776_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_66b0fbec1776_3.actions, e.action s = .yes) ∧
    (review check_66b0fbec1776_3 e = .gap ↔
      check_66b0fbec1776_3.actions ≠ [] ∧ e.scope check_66b0fbec1776_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_66b0fbec1776_3.actions, e.action s = .no) :=
  outcomes check_66b0fbec1776_3 e
example : tests check_66b0fbec1776_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
