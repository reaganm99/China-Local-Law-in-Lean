import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十六条（节选）　市住房和城乡建设主管部门应当组织制定历史建筑、传统风貌建筑保护修缮技术规范，加强对保护修缮的指导。
核对同一事项的多项行动记录
-/
def check_13d559671429_16 : Rule :=
  ⟨"市住房和城乡建设主管部门应当", ["组织制定历史建筑、传统风貌建筑保护修缮技术规范", "加强对保护修缮的指导"]⟩
theorem rule_13d559671429_16 (e : Evidence) :
    (review check_13d559671429_16 e = .supported ↔
      check_13d559671429_16.actions ≠ [] ∧ e.scope check_13d559671429_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_13d559671429_16.actions, e.action s = .yes) ∧
    (review check_13d559671429_16 e = .gap ↔
      check_13d559671429_16.actions ≠ [] ∧ e.scope check_13d559671429_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_13d559671429_16.actions, e.action s = .no) :=
  outcomes check_13d559671429_16 e
example : tests check_13d559671429_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第十条（节选）　市、区人民政府应当加强绿心产业发展引导，支持发展生态农业、旅游休闲和文化创意等特色产业。
核对同一事项的多项行动记录
-/
def check_f705b891eeef_10 : Rule :=
  ⟨"市、区人民政府应当", ["加强绿心产业发展引导", "支持发展生态农业、旅游休闲和文化创意等特色产业"]⟩
theorem rule_f705b891eeef_10 (e : Evidence) :
    (review check_f705b891eeef_10 e = .supported ↔
      check_f705b891eeef_10.actions ≠ [] ∧ e.scope check_f705b891eeef_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f705b891eeef_10.actions, e.action s = .yes) ∧
    (review check_f705b891eeef_10 e = .gap ↔
      check_f705b891eeef_10.actions ≠ [] ∧ e.scope check_f705b891eeef_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f705b891eeef_10.actions, e.action s = .no) :=
  outcomes check_f705b891eeef_10 e
example : tests check_f705b891eeef_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第三条（节选）　实施河湖林田长制，应当坚持生态优先、绿色发展、系统治理、部门联动、公众参与的原则，建立健全统一管理与分级管理相结合的制度体系。
核对同一事项的多项行动记录
-/
def check_684c6c0030a3_3 : Rule :=
  ⟨"实施河湖林田长制，应当", ["坚持生态优先、绿色发展、系统治理、部门联动、公众参与的原则", "建立健全统一管理与分级管理相结合的制度体系"]⟩
theorem rule_684c6c0030a3_3 (e : Evidence) :
    (review check_684c6c0030a3_3 e = .supported ↔
      check_684c6c0030a3_3.actions ≠ [] ∧ e.scope check_684c6c0030a3_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_684c6c0030a3_3.actions, e.action s = .yes) ∧
    (review check_684c6c0030a3_3 e = .gap ↔
      check_684c6c0030a3_3.actions ≠ [] ∧ e.scope check_684c6c0030a3_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_684c6c0030a3_3.actions, e.action s = .no) :=
  outcomes check_684c6c0030a3_3 e
example : tests check_684c6c0030a3_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
