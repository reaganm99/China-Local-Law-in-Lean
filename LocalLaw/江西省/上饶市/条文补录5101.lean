import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会根据各代表团和市人民代表大会有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_fd807b6b9127_22 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会根据各代表团和市人民代表大会有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_fd807b6b9127_22 (e : Evidence) :
    review check_fd807b6b9127_22 e = .entryMet ↔ entryConditions check_fd807b6b9127_22 e :=
  entry_iff check_fd807b6b9127_22 e
example : tests check_fd807b6b9127_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向市人民代表大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_fd807b6b9127_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向市人民代表大会报告，对该法规案的审议即行终止"⟩
theorem rule_fd807b6b9127_24 (e : Evidence) :
    review check_fd807b6b9127_24 e = .entryMet ↔ entryConditions check_fd807b6b9127_24 e :=
  entry_iff check_fd807b6b9127_24 e
example : tests check_fd807b6b9127_24 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十二条（节选）　列入市人民代表大会常务委员会会议议程的法规案，由市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构进行审议或者审查，提出意见，印发市人民代表大会常务委员会会议。
会议议程入口核对
-/
def check_fd807b6b9127_32 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .regulation, false, "由市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构进行审议或者审查，提出意见，印发市人民代表大会常务委员会会议"⟩
theorem rule_fd807b6b9127_32 (e : Evidence) :
    review check_fd807b6b9127_32 e = .entryMet ↔ entryConditions check_fd807b6b9127_32 e :=
  entry_iff check_fd807b6b9127_32 e
example : tests check_fd807b6b9127_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十五条（节选）　列入市人民代表大会常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向市人民代表大会常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_fd807b6b9127_45 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向市人民代表大会常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_fd807b6b9127_45 (e : Evidence) :
    review check_fd807b6b9127_45 e = .entryMet ↔ entryConditions check_fd807b6b9127_45 e :=
  entry_iff check_fd807b6b9127_45 e
example : tests check_fd807b6b9127_45 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
