import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团的审议意见，进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_35f278c2ae71_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团的审议意见，进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_35f278c2ae71_30 (e : Evidence) :
    review check_35f278c2ae71_30 e = .entryMet ↔ entryConditions check_35f278c2ae71_30 e :=
  entry_iff check_35f278c2ae71_30 e
example : tests check_35f278c2ae71_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，就法规案的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告。
会议议程入口核对
-/
def check_35f278c2ae71_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "必要时，主席团常务主席可以召开各代表团团长会议，就法规案的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告"⟩
theorem rule_35f278c2ae71_31 (e : Evidence) :
    review check_35f278c2ae71_31 e = .entryMet ↔ entryConditions check_35f278c2ae71_31 e :=
  entry_iff check_35f278c2ae71_31 e
example : tests check_35f278c2ae71_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_35f278c2ae71_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_35f278c2ae71_32 (e : Evidence) :
    review check_35f278c2ae71_32 e = .entryMet ↔ entryConditions check_35f278c2ae71_32 e :=
  entry_iff check_35f278c2ae71_32 e
example : tests check_35f278c2ae71_32 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十三条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_35f278c2ae71_43 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_35f278c2ae71_43 (e : Evidence) :
    review check_35f278c2ae71_43 e = .entryMet ↔ entryConditions check_35f278c2ae71_43 e :=
  entry_iff check_35f278c2ae71_43 e
example : tests check_35f278c2ae71_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五十五条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_35f278c2ae71_55 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_35f278c2ae71_55 (e : Evidence) :
    review check_35f278c2ae71_55 e = .entryMet ↔ entryConditions check_35f278c2ae71_55 e :=
  entry_iff check_35f278c2ae71_55 e
example : tests check_35f278c2ae71_55 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
