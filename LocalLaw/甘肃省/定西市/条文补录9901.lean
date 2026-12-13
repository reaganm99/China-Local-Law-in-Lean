import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四十三条（节选）　法规案经市人民代表大会常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由市人民代表大会常务委员会主任会议提出，经市人民代表大会常务委员会全体会议同意，可以暂不付表决，交市人民代表大会法制委员会和有关专门委员会进一步审议。
暂缓表决记录
-/
def check_fe4c05c628f2_43 : Rule :=
  ⟨"法规案经市人民代表大会常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由市人民代表大会常务委员会主任会议提出，经市人民代表大会常务委员会全体会议同意，", "暂不付表决，交市人民代表大会法制委员会和有关专门委员会进一步审议", .deferVote⟩
theorem rule_fe4c05c628f2_43 (e : Evidence) :
    (review check_fe4c05c628f2_43 e = success check_fe4c05c628f2_43.mode ↔
      e.scope check_fe4c05c628f2_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fe4c05c628f2_43 e = .yes ∧ e.actionRecord check_fe4c05c628f2_43.action = .yes) ∧
    (review check_fe4c05c628f2_43 e = .unused ↔
      e.scope check_fe4c05c628f2_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fe4c05c628f2_43 e, unused_iff check_fe4c05c628f2_43 e⟩
example : tests check_fe4c05c628f2_43 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
