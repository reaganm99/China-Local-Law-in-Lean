import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第八条（节选）　自治区人民代表大会会议举行前，自治区人民代表大会常务委员会可以组织代表研读讨论有关法规草案，征求代表的意见。
可选行为记录
-/
def check_86c365e18969_8 : Rule :=
  ⟨"自治区人民代表大会会议举行前，自治区人民代表大会常务委员会", "组织代表研读讨论有关法规草案，征求代表的意见", .ordinary⟩
theorem rule_86c365e18969_8 (e : Evidence) :
    (review check_86c365e18969_8 e = success check_86c365e18969_8.mode ↔
      e.scope check_86c365e18969_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_86c365e18969_8 e = .yes ∧ e.actionRecord check_86c365e18969_8.action = .yes) ∧
    (review check_86c365e18969_8 e = .unused ↔
      e.scope check_86c365e18969_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_86c365e18969_8 e, unused_iff check_86c365e18969_8 e⟩
example : tests check_86c365e18969_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十七条（节选）　自治区人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_86c365e18969_57 : Rule :=
  ⟨"自治区人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_86c365e18969_57 (e : Evidence) :
    (review check_86c365e18969_57 e = success check_86c365e18969_57.mode ↔
      e.scope check_86c365e18969_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_86c365e18969_57 e = .yes ∧ e.actionRecord check_86c365e18969_57.action = .yes) ∧
    (review check_86c365e18969_57 e = .unused ↔
      e.scope check_86c365e18969_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_86c365e18969_57 e, unused_iff check_86c365e18969_57 e⟩
example : tests check_86c365e18969_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
