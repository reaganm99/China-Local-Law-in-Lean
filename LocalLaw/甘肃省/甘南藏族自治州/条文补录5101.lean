import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第二十八条（节选）　列入自治州人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_e170ceb835b4_28 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_e170ceb835b4_28 (e : Evidence) :
    review check_e170ceb835b4_28 e = .entryMet ↔ entryConditions check_e170ceb835b4_28 e :=
  entry_iff check_e170ceb835b4_28 e
example : tests check_e170ceb835b4_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第二十九条（节选）　列入自治州人民代表大会会议议程的法规案，由自治州人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议讨论通过后，印发会议。
会议议程入口核对
-/
def check_e170ceb835b4_29 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由自治州人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议讨论通过后，印发会议"⟩
theorem rule_e170ceb835b4_29 (e : Evidence) :
    review check_e170ceb835b4_29 e = .entryMet ↔ entryConditions check_e170ceb835b4_29 e :=
  entry_iff check_e170ceb835b4_29 e
example : tests check_e170ceb835b4_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三十一条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_e170ceb835b4_31 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_e170ceb835b4_31 (e : Evidence) :
    review check_e170ceb835b4_31 e = .entryMet ↔ entryConditions check_e170ceb835b4_31 e :=
  entry_iff check_e170ceb835b4_31 e
example : tests check_e170ceb835b4_31 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，一般经两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_e170ceb835b4_38 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般经两次常务委员会会议审议后交付表决"⟩
theorem rule_e170ceb835b4_38 (e : Evidence) :
    review check_e170ceb835b4_38 e = .entryMet ↔ entryConditions check_e170ceb835b4_38 e :=
  entry_iff check_e170ceb835b4_38 e
example : tests check_e170ceb835b4_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
