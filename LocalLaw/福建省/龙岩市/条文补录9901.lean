import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十四条（节选）　市人民政府可以根据本市文明行为促进工作的现状和目标，确定依照本条例实施不文明行为重点治理的时段和区域，制定相应的工作方案并向社会公布。
可选行为记录
-/
def check_6e514d429798_34 : Rule :=
  ⟨"市人民政府", "根据本市文明行为促进工作的现状和目标，确定依照本条例实施不文明行为重点治理的时段和区域，制定相应的工作方案并向社会公布", .ordinary⟩
theorem rule_6e514d429798_34 (e : Evidence) :
    (review check_6e514d429798_34 e = success check_6e514d429798_34.mode ↔
      e.scope check_6e514d429798_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6e514d429798_34 e = .yes ∧ e.actionRecord check_6e514d429798_34.action = .yes) ∧
    (review check_6e514d429798_34 e = .unused ↔
      e.scope check_6e514d429798_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6e514d429798_34 e, unused_iff check_6e514d429798_34 e⟩
example : tests check_6e514d429798_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
