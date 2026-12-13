import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第十条（节选）　市人民代表大会常务委员会主任会议根据代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_f0f6c9e5c15a_10 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_f0f6c9e5c15a_10 (e : Evidence) :
    (review check_f0f6c9e5c15a_10 e = success check_f0f6c9e5c15a_10.mode ↔
      e.scope check_f0f6c9e5c15a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f0f6c9e5c15a_10 e = .yes ∧ e.actionRecord check_f0f6c9e5c15a_10.action = .yes) ∧
    (review check_f0f6c9e5c15a_10 e = .unused ↔
      e.scope check_f0f6c9e5c15a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f0f6c9e5c15a_10 e, unused_iff check_f0f6c9e5c15a_10 e⟩
example : tests check_f0f6c9e5c15a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
