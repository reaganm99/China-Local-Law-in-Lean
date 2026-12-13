import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十五条（节选）　市人大常委会审议议案或者报告时，发现重大问题需要进一步研究的，经主任会议提出，市人大常委会会议同意，可以暂停审议，先交有关市人大专门委员会或者市人大常委会工作机构研究提出意见，再由主任会议决定提交市人大常委会会议审议。
可选行为记录
-/
def check_e38eebb4a9e8_15 : Rule :=
  ⟨"市人大常委会审议议案或者报告时，发现重大问题需要进一步研究的，经主任会议提出，市人大常委会会议同意，", "暂停审议，先交有关市人大专门委员会或者市人大常委会工作机构研究提出意见，再由主任会议决定提交市人大常委会会议审议", .ordinary⟩
theorem rule_e38eebb4a9e8_15 (e : Evidence) :
    (review check_e38eebb4a9e8_15 e = success check_e38eebb4a9e8_15.mode ↔
      e.scope check_e38eebb4a9e8_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e38eebb4a9e8_15 e = .yes ∧ e.actionRecord check_e38eebb4a9e8_15.action = .yes) ∧
    (review check_e38eebb4a9e8_15 e = .unused ↔
      e.scope check_e38eebb4a9e8_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e38eebb4a9e8_15 e, unused_iff check_e38eebb4a9e8_15 e⟩
example : tests check_e38eebb4a9e8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第二十七条（节选）　列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，可以将法规、草案公布，征求意见。
可选行为记录
-/
def check_d80fd827f5dc_27 : Rule :=
  ⟨"列入常务委员会会议议程的重要的地方性法规案，经主任会议决定，", "将法规、草案公布，征求意见", .ordinary⟩
theorem rule_d80fd827f5dc_27 (e : Evidence) :
    (review check_d80fd827f5dc_27 e = success check_d80fd827f5dc_27.mode ↔
      e.scope check_d80fd827f5dc_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d80fd827f5dc_27 e = .yes ∧ e.actionRecord check_d80fd827f5dc_27.action = .yes) ∧
    (review check_d80fd827f5dc_27 e = .unused ↔
      e.scope check_d80fd827f5dc_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d80fd827f5dc_27 e, unused_iff check_d80fd827f5dc_27 e⟩
example : tests check_d80fd827f5dc_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《本溪市制定地方性法规程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801648d42de
原文节选
第三十条（节选）　法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会和有关的专门委员会进一步审议。
暂缓表决记录
-/
def check_d80fd827f5dc_30 : Rule :=
  ⟨"法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会和有关的专门委员会进一步审议", .deferVote⟩
theorem rule_d80fd827f5dc_30 (e : Evidence) :
    (review check_d80fd827f5dc_30 e = success check_d80fd827f5dc_30.mode ↔
      e.scope check_d80fd827f5dc_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d80fd827f5dc_30 e = .yes ∧ e.actionRecord check_d80fd827f5dc_30.action = .yes) ∧
    (review check_d80fd827f5dc_30 e = .unused ↔
      e.scope check_d80fd827f5dc_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d80fd827f5dc_30 e, unused_iff check_d80fd827f5dc_30 e⟩
example : tests check_d80fd827f5dc_30 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
