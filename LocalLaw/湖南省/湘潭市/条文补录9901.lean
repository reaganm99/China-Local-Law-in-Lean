import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第三十一条（节选）　地方性法规案经常务委员会两次或者三次会议审议后，部分修改的法规案、废止法规的决定案和其他有关法规问题的决定案经常务委员会一次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会和有关的专门委员会进一步审议。
暂缓表决记录
-/
def check_465b776b4f52_31 : Rule :=
  ⟨"地方性法规案经常务委员会两次或者三次会议审议后，部分修改的法规案、废止法规的决定案和其他有关法规问题的决定案经常务委员会一次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会和有关的专门委员会进一步审议", .deferVote⟩
theorem rule_465b776b4f52_31 (e : Evidence) :
    (review check_465b776b4f52_31 e = success check_465b776b4f52_31.mode ↔
      e.scope check_465b776b4f52_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_465b776b4f52_31 e = .yes ∧ e.actionRecord check_465b776b4f52_31.action = .yes) ∧
    (review check_465b776b4f52_31 e = .unused ↔
      e.scope check_465b776b4f52_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_465b776b4f52_31 e, unused_iff check_465b776b4f52_31 e⟩
example : tests check_465b776b4f52_31 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
