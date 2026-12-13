import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第二十条（节选）　重要立法项目可以由市人民代表大会常务委员会副主任和市人民政府副市长共同担任立法工作组长，协调解决立法中的重大问题和重要事项。
可选行为记录
-/
def check_321b9ca12ad7_20 : Rule :=
  ⟨"重要立法项目", "由市人民代表大会常务委员会副主任和市人民政府副市长共同担任立法工作组长，协调解决立法中的重大问题和重要事项", .ordinary⟩
theorem rule_321b9ca12ad7_20 (e : Evidence) :
    (review check_321b9ca12ad7_20 e = success check_321b9ca12ad7_20.mode ↔
      e.scope check_321b9ca12ad7_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_321b9ca12ad7_20 e = .yes ∧ e.actionRecord check_321b9ca12ad7_20.action = .yes) ∧
    (review check_321b9ca12ad7_20 e = .unused ↔
      e.scope check_321b9ca12ad7_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_321b9ca12ad7_20 e, unused_iff check_321b9ca12ad7_20 e⟩
example : tests check_321b9ca12ad7_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
