import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第八条（节选）　公民个人提出的立法项目建议，可以只写明需要通过立法解决的主要问题和初步建议意见。
可选行为记录
-/
def check_fa1053320658_8 : Rule :=
  ⟨"公民个人提出的立法项目建议，", "只写明需要通过立法解决的主要问题和初步建议意见", .ordinary⟩
theorem rule_fa1053320658_8 (e : Evidence) :
    (review check_fa1053320658_8 e = success check_fa1053320658_8.mode ↔
      e.scope check_fa1053320658_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa1053320658_8 e = .yes ∧ e.actionRecord check_fa1053320658_8.action = .yes) ∧
    (review check_fa1053320658_8 e = .unused ↔
      e.scope check_fa1053320658_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa1053320658_8 e, unused_iff check_fa1053320658_8 e⟩
example : tests check_fa1053320658_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十五条（节选）　市社会信用主管部门可以会同有关部门和单位，依据本市地方性法规编制仅适用于本市行政区域内的失信惩戒措施补充清单。
可选会同行为记录
-/
def check_14e16e130e0d_25 : Rule :=
  ⟨"市社会信用主管部门", "会同有关部门和单位，依据本市地方性法规编制仅适用于本市行政区域内的失信惩戒措施补充清单", .joint⟩
theorem rule_14e16e130e0d_25 (e : Evidence) :
    (review check_14e16e130e0d_25 e = success check_14e16e130e0d_25.mode ↔
      e.scope check_14e16e130e0d_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_14e16e130e0d_25 e = .yes ∧ e.actionRecord check_14e16e130e0d_25.action = .yes) ∧
    (review check_14e16e130e0d_25 e = .unused ↔
      e.scope check_14e16e130e0d_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_14e16e130e0d_25 e, unused_iff check_14e16e130e0d_25 e⟩
example : tests check_14e16e130e0d_25 =
    [.jointRecord, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .jointRecord, .jointRecord, .wrongRoute, .pending] := by rfl

end LocalLaw.Supplement
