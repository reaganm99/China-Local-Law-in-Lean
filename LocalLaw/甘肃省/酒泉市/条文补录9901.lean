import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十二条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_c3732a083d8c_42 : Rule :=
  ⟨"法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_c3732a083d8c_42 (e : Evidence) :
    (review check_c3732a083d8c_42 e = success check_c3732a083d8c_42.mode ↔
      e.scope check_c3732a083d8c_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c3732a083d8c_42 e = .yes ∧ e.actionRecord check_c3732a083d8c_42.action = .yes) ∧
    (review check_c3732a083d8c_42 e = .unused ↔
      e.scope check_c3732a083d8c_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c3732a083d8c_42 e, unused_iff check_c3732a083d8c_42 e⟩
example : tests check_c3732a083d8c_42 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
