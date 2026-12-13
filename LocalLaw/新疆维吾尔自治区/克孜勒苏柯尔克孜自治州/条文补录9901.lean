import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第七条（节选）　自治州人民代表大会常务委员会在自治州人民代表大会会议举行前，可以组织代表研读讨论有关法规草案，征求代表意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_073362df1073_7 : Rule :=
  ⟨"自治州人民代表大会常务委员会在自治州人民代表大会会议举行前，", "组织代表研读讨论有关法规草案，征求代表意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_073362df1073_7 (e : Evidence) :
    (review check_073362df1073_7 e = success check_073362df1073_7.mode ↔
      e.scope check_073362df1073_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_073362df1073_7 e = .yes ∧ e.actionRecord check_073362df1073_7.action = .yes) ∧
    (review check_073362df1073_7 e = .unused ↔
      e.scope check_073362df1073_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_073362df1073_7 e, unused_iff check_073362df1073_7 e⟩
example : tests check_073362df1073_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第五十六条（节选）　经会议主持人许可，发言时间可以适当延长。
可选行为记录
-/
def check_073362df1073_56 : Rule :=
  ⟨"经会议主持人许可，发言时间", "适当延长", .ordinary⟩
theorem rule_073362df1073_56 (e : Evidence) :
    (review check_073362df1073_56 e = success check_073362df1073_56.mode ↔
      e.scope check_073362df1073_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_073362df1073_56 e = .yes ∧ e.actionRecord check_073362df1073_56.action = .yes) ∧
    (review check_073362df1073_56 e = .unused ↔
      e.scope check_073362df1073_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_073362df1073_56 e, unused_iff check_073362df1073_56 e⟩
example : tests check_073362df1073_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
