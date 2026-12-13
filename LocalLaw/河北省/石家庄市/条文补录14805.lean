import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第四条（节选）　各级民政部门是殡葬管理的主管部门，也可以委托殡葬管理机构负责殡葬活动的管理。
可选委托记录
-/
def check_dca72305f2b7_4 : Rule :=
  ⟨"各级民政部门是殡葬管理的主管部门，也", "委托殡葬管理机构负责殡葬活动的管理", .delegate⟩
theorem rule_dca72305f2b7_4 (e : Evidence) :
    (review check_dca72305f2b7_4 e = success check_dca72305f2b7_4.mode ↔
      e.scope check_dca72305f2b7_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dca72305f2b7_4 e = .yes ∧ e.actionRecord check_dca72305f2b7_4.action = .yes) ∧
    (review check_dca72305f2b7_4 e = .unused ↔
      e.scope check_dca72305f2b7_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dca72305f2b7_4 e, unused_iff check_dca72305f2b7_4 e⟩
example : tests check_dca72305f2b7_4 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

end LocalLaw.Supplement
