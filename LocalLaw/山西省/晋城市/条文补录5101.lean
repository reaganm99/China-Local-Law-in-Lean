import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的法规案，法制委员会根据各代表团的审议意见和其他方面的意见对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后印发会议，由各代表团审议。
会议议程入口核对
-/
def check_a4984693d1e8_33 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "法制委员会根据各代表团的审议意见和其他方面的意见对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后印发会议，由各代表团审议"⟩
theorem rule_a4984693d1e8_33 (e : Evidence) :
    review check_a4984693d1e8_33 e = .entryMet ↔ entryConditions check_a4984693d1e8_33 e :=
  entry_iff check_a4984693d1e8_33 e
example : tests check_a4984693d1e8_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第三十六条（节选）　列入市人民代表大会会议议程的法规案，审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_a4984693d1e8_36 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_a4984693d1e8_36 (e : Evidence) :
    review check_a4984693d1e8_36 e = .entryMet ↔ entryConditions check_a4984693d1e8_36 e :=
  entry_iff check_a4984693d1e8_36 e
example : tests check_a4984693d1e8_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决；
会议议程入口核对
-/
def check_a4984693d1e8_44 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_a4984693d1e8_44 (e : Evidence) :
    review check_a4984693d1e8_44 e = .entryMet ↔ entryConditions check_a4984693d1e8_44 e :=
  entry_iff check_a4984693d1e8_44 e
example : tests check_a4984693d1e8_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十五条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作委员会应当对各方面的意见进行收集、整理，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议。
会议议程入口核对
-/
def check_a4984693d1e8_55 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作委员会应当对各方面的意见进行收集、整理，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议"⟩
theorem rule_a4984693d1e8_55 (e : Evidence) :
    review check_a4984693d1e8_55 e = .entryMet ↔ entryConditions check_a4984693d1e8_55 e :=
  entry_iff check_a4984693d1e8_55 e
example : tests check_a4984693d1e8_55 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十六条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议。
议程及表决前阶段核对
-/
def check_a4984693d1e8_56 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议"⟩
theorem rule_a4984693d1e8_56 (e : Evidence) :
    review check_a4984693d1e8_56 e = .entryMet ↔ entryConditions check_a4984693d1e8_56 e :=
  entry_iff check_a4984693d1e8_56 e
example : tests check_a4984693d1e8_56 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
