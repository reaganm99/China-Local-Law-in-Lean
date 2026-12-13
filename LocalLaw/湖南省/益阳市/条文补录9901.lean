import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第二十二条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致的，可以由法制委员会建议、主任会议决定，交付表决。
可选行为记录
-/
def check_239aa8b2b51d_22 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致的，", "由法制委员会建议、主任会议决定，交付表决", .ordinary⟩
theorem rule_239aa8b2b51d_22 (e : Evidence) :
    (review check_239aa8b2b51d_22 e = success check_239aa8b2b51d_22.mode ↔
      e.scope check_239aa8b2b51d_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_239aa8b2b51d_22 e = .yes ∧ e.actionRecord check_239aa8b2b51d_22.action = .yes) ∧
    (review check_239aa8b2b51d_22 e = .unused ↔
      e.scope check_239aa8b2b51d_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_239aa8b2b51d_22 e, unused_iff check_239aa8b2b51d_22 e⟩
example : tests check_239aa8b2b51d_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三十四条（节选）　地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_239aa8b2b51d_34 : Rule :=
  ⟨"地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_239aa8b2b51d_34 (e : Evidence) :
    (review check_239aa8b2b51d_34 e = success check_239aa8b2b51d_34.mode ↔
      e.scope check_239aa8b2b51d_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_239aa8b2b51d_34 e = .yes ∧ e.actionRecord check_239aa8b2b51d_34.action = .yes) ∧
    (review check_239aa8b2b51d_34 e = .unused ↔
      e.scope check_239aa8b2b51d_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_239aa8b2b51d_34 e, unused_iff check_239aa8b2b51d_34 e⟩
example : tests check_239aa8b2b51d_34 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
