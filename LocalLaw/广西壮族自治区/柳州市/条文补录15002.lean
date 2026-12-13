import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第四条（节选）　禁钓区之外，可以进行垂钓。
可选行为记录
-/
def check_c07b507d3d43_4 : Rule :=
  ⟨"禁钓区之外，", "进行垂钓", .ordinary⟩
theorem rule_c07b507d3d43_4 (e : Evidence) :
    (review check_c07b507d3d43_4 e = success check_c07b507d3d43_4.mode ↔
      e.scope check_c07b507d3d43_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c07b507d3d43_4 e = .yes ∧ e.actionRecord check_c07b507d3d43_4.action = .yes) ∧
    (review check_c07b507d3d43_4 e = .unused ↔
      e.scope check_c07b507d3d43_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c07b507d3d43_4 e, unused_iff check_c07b507d3d43_4 e⟩
example : tests check_c07b507d3d43_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
