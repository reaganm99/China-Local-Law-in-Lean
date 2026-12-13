import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第十五条（节选）　根据剑门蜀道保护的实际需要，依照有关法律法规和国土空间规划，可以在剑门蜀道保护范围外划定建设控制地带。
可选行为记录
-/
def check_d683bfa29475_15 : Rule :=
  ⟨"根据剑门蜀道保护的实际需要，依照有关法律法规和国土空间规划，", "在剑门蜀道保护范围外划定建设控制地带", .ordinary⟩
theorem rule_d683bfa29475_15 (e : Evidence) :
    (review check_d683bfa29475_15 e = success check_d683bfa29475_15.mode ↔
      e.scope check_d683bfa29475_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d683bfa29475_15 e = .yes ∧ e.actionRecord check_d683bfa29475_15.action = .yes) ∧
    (review check_d683bfa29475_15 e = .unused ↔
      e.scope check_d683bfa29475_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d683bfa29475_15 e, unused_iff check_d683bfa29475_15 e⟩
example : tests check_d683bfa29475_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
