import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的议案，提案人应当向大会秘书处提供有关资料和说明。
会议议程入口核对
-/
def check_d51fe30272d4_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .motion, false, "提案人应当向大会秘书处提供有关资料和说明"⟩
theorem rule_d51fe30272d4_31 (e : Evidence) :
    review check_d51fe30272d4_31 e = .entryMet ↔ entryConditions check_d51fe30272d4_31 e :=
  entry_iff check_d51fe30272d4_31 e
example : tests check_d51fe30272d4_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的议案，由各代表团进行审议，主席团可以同时将该议案交市人民代表大会有关专门委员会进行审议并提出书面报告，经主席团会议审议决定将该议案提请市人民代表大会全体会议表决。
会议议程入口核对
-/
def check_d51fe30272d4_33 : Rule :=
  ⟨"市人民代表大会会议", .congress, .motion, false, "由各代表团进行审议，主席团可以同时将该议案交市人民代表大会有关专门委员会进行审议并提出书面报告，经主席团会议审议决定将该议案提请市人民代表大会全体会议表决"⟩
theorem rule_d51fe30272d4_33 (e : Evidence) :
    review check_d51fe30272d4_33 e = .entryMet ↔ entryConditions check_d51fe30272d4_33 e :=
  entry_iff check_d51fe30272d4_33 e
example : tests check_d51fe30272d4_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十九条（节选）　列入市人民代表大会常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向市人民代表大会常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_6e1533977beb_49 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向市人民代表大会常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_6e1533977beb_49 (e : Evidence) :
    review check_6e1533977beb_49 e = .entryMet ↔ entryConditions check_6e1533977beb_49 e :=
  entry_iff check_6e1533977beb_49 e
example : tests check_6e1533977beb_49 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
