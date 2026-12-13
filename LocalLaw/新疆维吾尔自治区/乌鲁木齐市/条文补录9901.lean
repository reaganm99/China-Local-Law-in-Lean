import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第十一条（节选）　市委、市政府领导干部可以领衔督办相关领域的代表建议，推动提高代表建议办理质量。
可选行为记录
-/
def check_03b132b1d4ce_11 : Rule :=
  ⟨"市委、市政府领导干部", "领衔督办相关领域的代表建议，推动提高代表建议办理质量", .ordinary⟩
theorem rule_03b132b1d4ce_11 (e : Evidence) :
    (review check_03b132b1d4ce_11 e = success check_03b132b1d4ce_11.mode ↔
      e.scope check_03b132b1d4ce_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_03b132b1d4ce_11 e = .yes ∧ e.actionRecord check_03b132b1d4ce_11.action = .yes) ∧
    (review check_03b132b1d4ce_11 e = .unused ↔
      e.scope check_03b132b1d4ce_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_03b132b1d4ce_11 e, unused_iff check_03b132b1d4ce_11 e⟩
example : tests check_03b132b1d4ce_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
