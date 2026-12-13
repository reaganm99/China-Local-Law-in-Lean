import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十四条（节选）　常务委员会根据调查委员会提出的调查报告，可以作出相应的决议、决定。
可选行为记录
-/
def check_5c7e6830570b_24 : Rule :=
  ⟨"常务委员会根据调查委员会提出的调查报告，", "作出相应的决议、决定", .ordinary⟩
theorem rule_5c7e6830570b_24 (e : Evidence) :
    (review check_5c7e6830570b_24 e = success check_5c7e6830570b_24.mode ↔
      e.scope check_5c7e6830570b_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5c7e6830570b_24 e = .yes ∧ e.actionRecord check_5c7e6830570b_24.action = .yes) ∧
    (review check_5c7e6830570b_24 e = .unused ↔
      e.scope check_5c7e6830570b_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5c7e6830570b_24 e, unused_iff check_5c7e6830570b_24 e⟩
example : tests check_5c7e6830570b_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会、常务委员会工作机构可以就有关问题开展调研询问，并向常务委员会或者主任会议提出报告。
可选行为记录
-/
def check_5c7e6830570b_30 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会、常务委员会工作机构", "就有关问题开展调研询问，并向常务委员会或者主任会议提出报告", .ordinary⟩
theorem rule_5c7e6830570b_30 (e : Evidence) :
    (review check_5c7e6830570b_30 e = success check_5c7e6830570b_30.mode ↔
      e.scope check_5c7e6830570b_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5c7e6830570b_30 e = .yes ∧ e.actionRecord check_5c7e6830570b_30.action = .yes) ∧
    (review check_5c7e6830570b_30 e = .unused ↔
      e.scope check_5c7e6830570b_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5c7e6830570b_30 e, unused_iff check_5c7e6830570b_30 e⟩
example : tests check_5c7e6830570b_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
