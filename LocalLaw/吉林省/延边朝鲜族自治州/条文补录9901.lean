import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十九条（节选）　列入代表大会会议议程的法规案一般经过常务委员会会议两次审议，意见不一致，复杂、涉及面广的法规案可以多次审议。
可选行为记录
-/
def check_820c4fada633_19 : Rule :=
  ⟨"列入代表大会会议议程的法规案一般经过常务委员会会议两次审议，意见不一致，复杂、涉及面广的法规案", "多次审议", .ordinary⟩
theorem rule_820c4fada633_19 (e : Evidence) :
    (review check_820c4fada633_19 e = success check_820c4fada633_19.mode ↔
      e.scope check_820c4fada633_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_820c4fada633_19 e = .yes ∧ e.actionRecord check_820c4fada633_19.action = .yes) ∧
    (review check_820c4fada633_19 e = .unused ↔
      e.scope check_820c4fada633_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_820c4fada633_19 e, unused_iff check_820c4fada633_19 e⟩
example : tests check_820c4fada633_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
