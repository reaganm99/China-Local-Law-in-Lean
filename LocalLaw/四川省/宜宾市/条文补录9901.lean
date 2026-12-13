import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第十五条（节选）　待建土地、空闲厂区、边角空地、未移交道路或者其他闲置场所，经土地使用权人同意，可以由县级人民政府依照法定程序，设置临时城镇公共停车场。
可选行为记录
-/
def check_2cebf5a3fb07_15 : Rule :=
  ⟨"待建土地、空闲厂区、边角空地、未移交道路或者其他闲置场所，经土地使用权人同意，", "由县级人民政府依照法定程序，设置临时城镇公共停车场", .ordinary⟩
theorem rule_2cebf5a3fb07_15 (e : Evidence) :
    (review check_2cebf5a3fb07_15 e = success check_2cebf5a3fb07_15.mode ↔
      e.scope check_2cebf5a3fb07_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2cebf5a3fb07_15 e = .yes ∧ e.actionRecord check_2cebf5a3fb07_15.action = .yes) ∧
    (review check_2cebf5a3fb07_15 e = .unused ↔
      e.scope check_2cebf5a3fb07_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2cebf5a3fb07_15 e, unused_iff check_2cebf5a3fb07_15 e⟩
example : tests check_2cebf5a3fb07_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
