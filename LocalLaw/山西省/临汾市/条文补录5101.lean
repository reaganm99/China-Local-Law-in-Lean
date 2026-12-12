import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十九条（节选）　列入会议议程的议案，由各代表团进行审议，主席团可以交有关专门委员会进行审议、提出报告。
会议议程入口核对
-/
def check_b6a7b4277352_29 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团进行审议，主席团可以交有关专门委员会进行审议、提出报告"⟩
theorem rule_b6a7b4277352_29 (e : Evidence) :
    review check_b6a7b4277352_29 e = .entryMet ↔ entryConditions check_b6a7b4277352_29 e :=
  entry_iff check_b6a7b4277352_29 e
example : tests check_b6a7b4277352_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第三十四条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_b6a7b4277352_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_b6a7b4277352_34 (e : Evidence) :
    review check_b6a7b4277352_34 e = .entryMet ↔ entryConditions check_b6a7b4277352_34 e :=
  entry_iff check_b6a7b4277352_34 e
example : tests check_b6a7b4277352_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_832ca0ef4d41_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_832ca0ef4d41_31 (e : Evidence) :
    review check_832ca0ef4d41_31 e = .entryMet ↔ entryConditions check_832ca0ef4d41_31 e :=
  entry_iff check_832ca0ef4d41_31 e
example : tests check_832ca0ef4d41_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，终止该法规案的审议。
议程及表决前阶段核对
-/
def check_832ca0ef4d41_34 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，终止该法规案的审议"⟩
theorem rule_832ca0ef4d41_34 (e : Evidence) :
    review check_832ca0ef4d41_34 e = .entryMet ↔ entryConditions check_832ca0ef4d41_34 e :=
  entry_iff check_832ca0ef4d41_34 e
example : tests check_832ca0ef4d41_34 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十四条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作委员会应当对各方面的意见进行收集整理，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议。
会议议程入口核对
-/
def check_832ca0ef4d41_54 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作委员会应当对各方面的意见进行收集整理，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议"⟩
theorem rule_832ca0ef4d41_54 (e : Evidence) :
    review check_832ca0ef4d41_54 e = .entryMet ↔ entryConditions check_832ca0ef4d41_54 e :=
  entry_iff check_832ca0ef4d41_54 e
example : tests check_832ca0ef4d41_54 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十五条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议。
议程及表决前阶段核对
-/
def check_832ca0ef4d41_55 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议"⟩
theorem rule_832ca0ef4d41_55 (e : Evidence) :
    review check_832ca0ef4d41_55 e = .entryMet ↔ entryConditions check_832ca0ef4d41_55 e :=
  entry_iff check_832ca0ef4d41_55 e
example : tests check_832ca0ef4d41_55 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十七条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_832ca0ef4d41_57 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_832ca0ef4d41_57 (e : Evidence) :
    review check_832ca0ef4d41_57 e = .entryMet ↔ entryConditions check_832ca0ef4d41_57 e :=
  entry_iff check_832ca0ef4d41_57 e
example : tests check_832ca0ef4d41_57 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
