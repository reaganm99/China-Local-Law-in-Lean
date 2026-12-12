import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十六条（节选）　列入会议议程的议案，由主席团提交各代表团审议，可以并交有关专门委员会审议或者议案审查委员会审查并提出报告，由主席团决定提请大会全体会议表决。
会议议程入口核对
-/
def check_0e2a86c0d302_26 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由主席团提交各代表团审议，可以并交有关专门委员会审议或者议案审查委员会审查并提出报告，由主席团决定提请大会全体会议表决"⟩
theorem rule_0e2a86c0d302_26 (e : Evidence) :
    review check_0e2a86c0d302_26 e = .entryMet ↔ entryConditions check_0e2a86c0d302_26 e :=
  entry_iff check_0e2a86c0d302_26 e
example : tests check_0e2a86c0d302_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十条（节选）　列入会议议程的议案，在审议中认为有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会在本次会议闭会后审议决定，并报下次会议备案，或者提请下次会议审议。
会议议程入口核对
-/
def check_0e2a86c0d302_30 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中认为有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会在本次会议闭会后审议决定，并报下次会议备案，或者提请下次会议审议"⟩
theorem rule_0e2a86c0d302_30 (e : Evidence) :
    review check_0e2a86c0d302_30 e = .entryMet ↔ entryConditions check_0e2a86c0d302_30 e :=
  entry_iff check_0e2a86c0d302_30 e
example : tests check_0e2a86c0d302_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十八条（节选）　列入省人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_5801dd930fe3_28 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_5801dd930fe3_28 (e : Evidence) :
    review check_5801dd930fe3_28 e = .entryMet ↔ entryConditions check_5801dd930fe3_28 e :=
  entry_iff check_5801dd930fe3_28 e
example : tests check_5801dd930fe3_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十九条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果的报告和法规草案修改稿；
会议议程入口核对
-/
def check_5801dd930fe3_29 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果的报告和法规草案修改稿"⟩
theorem rule_5801dd930fe3_29 (e : Evidence) :
    review check_5801dd930fe3_29 e = .entryMet ↔ entryConditions check_5801dd930fe3_29 e :=
  entry_iff check_5801dd930fe3_29 e
example : tests check_5801dd930fe3_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十二条（节选）　列入省人民代表大会会议议程的法规案，审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会进一步审议，作出决定，并将决定情况向省人民代表大会下次会议报告；
会议议程入口核对
-/
def check_5801dd930fe3_32 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会进一步审议，作出决定，并将决定情况向省人民代表大会下次会议报告"⟩
theorem rule_5801dd930fe3_32 (e : Evidence) :
    review check_5801dd930fe3_32 e = .entryMet ↔ entryConditions check_5801dd930fe3_32 e :=
  entry_iff check_5801dd930fe3_32 e
example : tests check_5801dd930fe3_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决；
会议议程入口核对
-/
def check_5801dd930fe3_41 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_5801dd930fe3_41 (e : Evidence) :
    review check_5801dd930fe3_41 e = .entryMet ↔ entryConditions check_5801dd930fe3_41 e :=
  entry_iff check_5801dd930fe3_41 e
example : tests check_5801dd930fe3_41 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十三条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作委员会应当对各方面的意见进行收集、整理，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议。
会议议程入口核对
-/
def check_5801dd930fe3_53 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作委员会应当对各方面的意见进行收集、整理，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议"⟩
theorem rule_5801dd930fe3_53 (e : Evidence) :
    review check_5801dd930fe3_53 e = .entryMet ↔ entryConditions check_5801dd930fe3_53 e :=
  entry_iff check_5801dd930fe3_53 e
example : tests check_5801dd930fe3_53 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十四条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议。
议程及表决前阶段核对
-/
def check_5801dd930fe3_54 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议"⟩
theorem rule_5801dd930fe3_54 (e : Evidence) :
    review check_5801dd930fe3_54 e = .entryMet ↔ entryConditions check_5801dd930fe3_54 e :=
  entry_iff check_5801dd930fe3_54 e
example : tests check_5801dd930fe3_54 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十六条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_5801dd930fe3_56 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_5801dd930fe3_56 (e : Evidence) :
    review check_5801dd930fe3_56 e = .entryMet ↔ entryConditions check_5801dd930fe3_56 e :=
  entry_iff check_5801dd930fe3_56 e
example : tests check_5801dd930fe3_56 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
