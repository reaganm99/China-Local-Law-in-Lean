import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十二条（节选）　市辖区集中式饮用水水源保护区的划定以保护区内的水质能满足相应标准为原则，分为一级保护区、二级保护区，必要时，可以在饮用水水源保护区外围划定准保护区。
可选行为记录
-/
def check_45ea263bbe27_12 : Rule :=
  ⟨"市辖区集中式饮用水水源保护区的划定以保护区内的水质能满足相应标准为原则，分为一级保护区、二级保护区，必要时，", "在饮用水水源保护区外围划定准保护区", .ordinary⟩
theorem rule_45ea263bbe27_12 (e : Evidence) :
    (review check_45ea263bbe27_12 e = success check_45ea263bbe27_12.mode ↔
      e.scope check_45ea263bbe27_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_45ea263bbe27_12 e = .yes ∧ e.actionRecord check_45ea263bbe27_12.action = .yes) ∧
    (review check_45ea263bbe27_12 e = .unused ↔
      e.scope check_45ea263bbe27_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_45ea263bbe27_12 e, unused_iff check_45ea263bbe27_12 e⟩
example : tests check_45ea263bbe27_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
