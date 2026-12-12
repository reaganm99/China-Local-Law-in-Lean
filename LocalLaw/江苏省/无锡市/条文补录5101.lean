import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_277a9dd402aa_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_277a9dd402aa_26 (e : Evidence) :
    review check_277a9dd402aa_26 e = .entryMet ↔ entryConditions check_277a9dd402aa_26 e :=
  entry_iff check_277a9dd402aa_26 e
example : tests check_277a9dd402aa_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十七条（节选）　列入常务委员会会议议程的地方性法规案，一般经两次常务委员会会议审议后即交付表决，或者经两次常务委员会会议审议后，提请下一次常务委员会会议表决。
会议议程入口核对
-/
def check_277a9dd402aa_27 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般经两次常务委员会会议审议后即交付表决，或者经两次常务委员会会议审议后，提请下一次常务委员会会议表决"⟩
theorem rule_277a9dd402aa_27 (e : Evidence) :
    review check_277a9dd402aa_27 e = .entryMet ↔ entryConditions check_277a9dd402aa_27 e :=
  entry_iff check_277a9dd402aa_27 e
example : tests check_277a9dd402aa_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
