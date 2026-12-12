import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，经主席团会议审议通过后，印发给各代表团审议。
会议议程入口核对
-/
def check_7b2fa61a8f39_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，经主席团会议审议通过后，印发给各代表团审议"⟩
theorem rule_7b2fa61a8f39_29 (e : Evidence) :
    review check_7b2fa61a8f39_29 e = .entryMet ↔ entryConditions check_7b2fa61a8f39_29 e :=
  entry_iff check_7b2fa61a8f39_29 e
example : tests check_7b2fa61a8f39_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以就地方性法规案中的重大问题召开各代表团团长会议，也可以就地方性法规案中重大的专门性问题召集代表团推选的有关代表会议，进行审议，并将审议意见向主席团报告。
会议议程入口核对
-/
def check_7b2fa61a8f39_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "必要时，主席团常务主席可以就地方性法规案中的重大问题召开各代表团团长会议，也可以就地方性法规案中重大的专门性问题召集代表团推选的有关代表会议，进行审议，并将审议意见向主席团报告"⟩
theorem rule_7b2fa61a8f39_30 (e : Evidence) :
    review check_7b2fa61a8f39_30 e = .entryMet ↔ entryConditions check_7b2fa61a8f39_30 e :=
  entry_iff check_7b2fa61a8f39_30 e
example : tests check_7b2fa61a8f39_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_7b2fa61a8f39_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_7b2fa61a8f39_31 (e : Evidence) :
    review check_7b2fa61a8f39_31 e = .entryMet ↔ entryConditions check_7b2fa61a8f39_31 e :=
  entry_iff check_7b2fa61a8f39_31 e
example : tests check_7b2fa61a8f39_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_7b2fa61a8f39_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_7b2fa61a8f39_32 (e : Evidence) :
    review check_7b2fa61a8f39_32 e = .entryMet ↔ entryConditions check_7b2fa61a8f39_32 e :=
  entry_iff check_7b2fa61a8f39_32 e
example : tests check_7b2fa61a8f39_32 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三十八条（节选）　列入常务委员会会议议程的地方性法规案，一般经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_7b2fa61a8f39_38 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般经两次常务委员会会议审议后再交付表决"⟩
theorem rule_7b2fa61a8f39_38 (e : Evidence) :
    review check_7b2fa61a8f39_38 e = .entryMet ↔ entryConditions check_7b2fa61a8f39_38 e :=
  entry_iff check_7b2fa61a8f39_38 e
example : tests check_7b2fa61a8f39_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第五十一条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_7b2fa61a8f39_51 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该地方性法规案的审议即行终止"⟩
theorem rule_7b2fa61a8f39_51 (e : Evidence) :
    review check_7b2fa61a8f39_51 e = .entryMet ↔ entryConditions check_7b2fa61a8f39_51 e :=
  entry_iff check_7b2fa61a8f39_51 e
example : tests check_7b2fa61a8f39_51 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
