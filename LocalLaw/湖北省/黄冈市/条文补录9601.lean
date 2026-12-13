import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第三条（节选）　养老服务应当坚持党的领导，遵循政府主导、家庭尽责、社会参与、以人为本、共建共享、普惠多样的原则，构建居家社区机构相协调、医养康养相结合、城乡发展相均衡的养老服务体系。
核对同一事项的多项行动记录
-/
def check_2fd93f15a258_3 : Rule :=
  ⟨"养老服务应当", ["坚持党的领导", "遵循政府主导、家庭尽责、社会参与、以人为本、共建共享、普惠多样的原则", "构建居家社区机构相协调、医养康养相结合、城乡发展相均衡的养老服务体系"]⟩
theorem rule_2fd93f15a258_3 (e : Evidence) :
    (review check_2fd93f15a258_3 e = .supported ↔
      check_2fd93f15a258_3.actions ≠ [] ∧ e.scope check_2fd93f15a258_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2fd93f15a258_3.actions, e.action s = .yes) ∧
    (review check_2fd93f15a258_3 e = .gap ↔
      check_2fd93f15a258_3.actions ≠ [] ∧ e.scope check_2fd93f15a258_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2fd93f15a258_3.actions, e.action s = .no) :=
  outcomes check_2fd93f15a258_3 e
example : tests check_2fd93f15a258_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第三条（节选）　白莲河库区水环境保护应当坚持中国共产党的领导，遵循政府主导、科学规划、综合治理、社会参与、保护优先、绿色发展的原则。
核对同一事项的多项行动记录
-/
def check_4d5783b3d225_3 : Rule :=
  ⟨"白莲河库区水环境保护应当", ["坚持中国共产党的领导", "遵循政府主导、科学规划、综合治理、社会参与、保护优先、绿色发展的原则"]⟩
theorem rule_4d5783b3d225_3 (e : Evidence) :
    (review check_4d5783b3d225_3 e = .supported ↔
      check_4d5783b3d225_3.actions ≠ [] ∧ e.scope check_4d5783b3d225_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4d5783b3d225_3.actions, e.action s = .yes) ∧
    (review check_4d5783b3d225_3 e = .gap ↔
      check_4d5783b3d225_3.actions ≠ [] ∧ e.scope check_4d5783b3d225_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4d5783b3d225_3.actions, e.action s = .no) :=
  outcomes check_4d5783b3d225_3 e
example : tests check_4d5783b3d225_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
