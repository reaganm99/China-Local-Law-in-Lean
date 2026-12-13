import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文节选
第二十八条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议对地方性法规案中的重要问题进行审议。
可选行为记录
-/
def check_652c6102c8f6_28 : Rule :=
  ⟨"常务委员会审议地方性法规案时，根据需要，", "召开联组会议对地方性法规案中的重要问题进行审议", .ordinary⟩
theorem rule_652c6102c8f6_28 (e : Evidence) :
    (review check_652c6102c8f6_28 e = success check_652c6102c8f6_28.mode ↔
      e.scope check_652c6102c8f6_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_652c6102c8f6_28 e = .yes ∧ e.actionRecord check_652c6102c8f6_28.action = .yes) ∧
    (review check_652c6102c8f6_28 e = .unused ↔
      e.scope check_652c6102c8f6_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_652c6102c8f6_28 e, unused_iff check_652c6102c8f6_28 e⟩
example : tests check_652c6102c8f6_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
