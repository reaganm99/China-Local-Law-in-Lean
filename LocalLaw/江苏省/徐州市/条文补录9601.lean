import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第三十四条（节选）　自然资源和规划主管部门在审批变更前应当采取公示、听证会、座谈会等形式，听取利害关系人的意见。
核对同一事项的多项行动记录
-/
def check_759c76a728db_34 : Rule :=
  ⟨"自然资源和规划主管部门在审批变更前应当", ["采取公示、听证会、座谈会等形式", "听取利害关系人的意见"]⟩
theorem rule_759c76a728db_34 (e : Evidence) :
    (review check_759c76a728db_34 e = .supported ↔
      check_759c76a728db_34.actions ≠ [] ∧ e.scope check_759c76a728db_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_759c76a728db_34.actions, e.action s = .yes) ∧
    (review check_759c76a728db_34 e = .gap ↔
      check_759c76a728db_34.actions ≠ [] ∧ e.scope check_759c76a728db_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_759c76a728db_34.actions, e.action s = .no) :=
  outcomes check_759c76a728db_34 e
example : tests check_759c76a728db_34 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第三条（节选）　文明行为促进工作应当弘扬有情有义、诚实诚信、开明开放、创业创新的徐州精神，建设整洁环保的生活环境、便捷高效的服务体系、规范有序的社会秩序。
核对同一事项的多项行动记录
-/
def check_ff3fe3fcde9a_3 : Rule :=
  ⟨"文明行为促进工作应当", ["弘扬有情有义、诚实诚信、开明开放、创业创新的徐州精神", "建设整洁环保的生活环境、便捷高效的服务体系、规范有序的社会秩序"]⟩
theorem rule_ff3fe3fcde9a_3 (e : Evidence) :
    (review check_ff3fe3fcde9a_3 e = .supported ↔
      check_ff3fe3fcde9a_3.actions ≠ [] ∧ e.scope check_ff3fe3fcde9a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ff3fe3fcde9a_3.actions, e.action s = .yes) ∧
    (review check_ff3fe3fcde9a_3 e = .gap ↔
      check_ff3fe3fcde9a_3.actions ≠ [] ∧ e.scope check_ff3fe3fcde9a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ff3fe3fcde9a_3.actions, e.action s = .no) :=
  outcomes check_ff3fe3fcde9a_3 e
example : tests check_ff3fe3fcde9a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
