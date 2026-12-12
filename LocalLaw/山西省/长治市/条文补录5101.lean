import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十九条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决；
会议议程入口核对
-/
def check_ff67299ea24b_29 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_ff67299ea24b_29 (e : Evidence) :
    review check_ff67299ea24b_29 e = .entryMet ↔ entryConditions check_ff67299ea24b_29 e :=
  entry_iff check_ff67299ea24b_29 e
example : tests check_ff67299ea24b_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议。
议程及表决前阶段核对
-/
def check_ff67299ea24b_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议"⟩
theorem rule_ff67299ea24b_40 (e : Evidence) :
    review check_ff67299ea24b_40 e = .entryMet ↔ entryConditions check_ff67299ea24b_40 e :=
  entry_iff check_ff67299ea24b_40 e
example : tests check_ff67299ea24b_40 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年的，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_ff67299ea24b_41 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年的，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_ff67299ea24b_41 (e : Evidence) :
    review check_ff67299ea24b_41 e = .entryMet ↔ entryConditions check_ff67299ea24b_41 e :=
  entry_iff check_ff67299ea24b_41 e
example : tests check_ff67299ea24b_41 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
