import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十六条（节选）　提议案的机关的负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_10f051256158_26 : Rule :=
  ⟨"提议案的机关的负责人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_10f051256158_26 (e : Evidence) :
    (review check_10f051256158_26 e = success check_10f051256158_26.mode ↔
      e.scope check_10f051256158_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_10f051256158_26 e = .yes ∧ e.actionRecord check_10f051256158_26.action = .yes) ∧
    (review check_10f051256158_26 e = .unused ↔
      e.scope check_10f051256158_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_10f051256158_26 e, unused_iff check_10f051256158_26 e⟩
example : tests check_10f051256158_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十八条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_10f051256158_28 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，联组会议或者全体会议同意，", "暂不付表决，交有关专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_10f051256158_28 (e : Evidence) :
    (review check_10f051256158_28 e = success check_10f051256158_28.mode ↔
      e.scope check_10f051256158_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_10f051256158_28 e = .yes ∧ e.actionRecord check_10f051256158_28.action = .yes) ∧
    (review check_10f051256158_28 e = .unused ↔
      e.scope check_10f051256158_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_10f051256158_28 e, unused_iff check_10f051256158_28 e⟩
example : tests check_10f051256158_28 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十九条（节选）　常务委员会认为必要时，可以组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_10f051256158_29 : Rule :=
  ⟨"常务委员会认为必要时，", "组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_10f051256158_29 (e : Evidence) :
    (review check_10f051256158_29 e = success check_10f051256158_29.mode ↔
      e.scope check_10f051256158_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_10f051256158_29 e = .yes ∧ e.actionRecord check_10f051256158_29.action = .yes) ∧
    (review check_10f051256158_29 e = .unused ↔
      e.scope check_10f051256158_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_10f051256158_29 e, unused_iff check_10f051256158_29 e⟩
example : tests check_10f051256158_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十五条（节选）　秘书处可以下设若干工作组。
可选行为记录
-/
def check_4644d65bf309_15 : Rule :=
  ⟨"秘书处", "下设若干工作组", .ordinary⟩
theorem rule_4644d65bf309_15 (e : Evidence) :
    (review check_4644d65bf309_15 e = success check_4644d65bf309_15.mode ↔
      e.scope check_4644d65bf309_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4644d65bf309_15 e = .yes ∧ e.actionRecord check_4644d65bf309_15.action = .yes) ∧
    (review check_4644d65bf309_15 e = .unused ↔
      e.scope check_4644d65bf309_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4644d65bf309_15 e, unused_iff check_4644d65bf309_15 e⟩
example : tests check_4644d65bf309_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
