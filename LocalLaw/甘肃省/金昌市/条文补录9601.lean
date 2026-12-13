import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第四十五条（节选）　市住房和城乡建设主管部门应当发布住宅小区物业服务项目清单，明确物业服务内容和标准。
核对同一事项的多项行动记录
-/
def check_376494846322_45 : Rule :=
  ⟨"市住房和城乡建设主管部门应当", ["发布住宅小区物业服务项目清单", "明确物业服务内容和标准"]⟩
theorem rule_376494846322_45 (e : Evidence) :
    (review check_376494846322_45 e = .supported ↔
      check_376494846322_45.actions ≠ [] ∧ e.scope check_376494846322_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_376494846322_45.actions, e.action s = .yes) ∧
    (review check_376494846322_45 e = .gap ↔
      check_376494846322_45.actions ≠ [] ∧ e.scope check_376494846322_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_376494846322_45.actions, e.action s = .no) :=
  outcomes check_376494846322_45 e
example : tests check_376494846322_45 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
