import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第十九条（节选）　列入自治州人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_f8464127ec6a_19 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_f8464127ec6a_19 (e : Evidence) :
    review check_f8464127ec6a_19 e = .entryMet ↔ entryConditions check_f8464127ec6a_19 e :=
  entry_iff check_f8464127ec6a_19 e
example : tests check_f8464127ec6a_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_f8464127ec6a_20 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_f8464127ec6a_20 (e : Evidence) :
    review check_f8464127ec6a_20 e = .entryMet ↔ entryConditions check_f8464127ec6a_20 e :=
  entry_iff check_f8464127ec6a_20 e
example : tests check_f8464127ec6a_20 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十八条（节选）　列入常务委员会会议议程的法规案，一般应当经过两次常务委员会会议审议后再交付表决；
会议议程入口核对
-/
def check_f8464127ec6a_28 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经过两次常务委员会会议审议后再交付表决"⟩
theorem rule_f8464127ec6a_28 (e : Evidence) :
    review check_f8464127ec6a_28 e = .entryMet ↔ entryConditions check_f8464127ec6a_28 e :=
  entry_iff check_f8464127ec6a_28 e
example : tests check_f8464127ec6a_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送交法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_f8464127ec6a_37 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送交法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_f8464127ec6a_37 (e : Evidence) :
    review check_f8464127ec6a_37 e = .entryMet ↔ entryConditions check_f8464127ec6a_37 e :=
  entry_iff check_f8464127ec6a_37 e
example : tests check_f8464127ec6a_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_f8464127ec6a_38 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_f8464127ec6a_38 (e : Evidence) :
    review check_f8464127ec6a_38 e = .entryMet ↔ entryConditions check_f8464127ec6a_38 e :=
  entry_iff check_f8464127ec6a_38 e
example : tests check_f8464127ec6a_38 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十六条（节选）　列入会议议程的议案，由各代表团进行审议，由主席团决定提请自治州人民代表大会全体会议表决；
会议议程入口核对
-/
def check_073362df1073_26 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团进行审议，由主席团决定提请自治州人民代表大会全体会议表决"⟩
theorem rule_073362df1073_26 (e : Evidence) :
    review check_073362df1073_26 e = .entryMet ↔ entryConditions check_073362df1073_26 e :=
  entry_iff check_073362df1073_26 e
example : tests check_073362df1073_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十九条（节选）　列入会议议程的议案，在审议过程中有重大问题需要进一步研究的，经主席团提出，由自治州人民代表大会全体会议决定，可以授权自治州人民代表大会常务委员会审议决定，报自治州人民代表大会下次会议备案，或者交由自治州人民代表大会常务委员会提出报告，提请自治州人民代表大会下次会议审议。
会议议程入口核对
-/
def check_073362df1073_29 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议过程中有重大问题需要进一步研究的，经主席团提出，由自治州人民代表大会全体会议决定，可以授权自治州人民代表大会常务委员会审议决定，报自治州人民代表大会下次会议备案，或者交由自治州人民代表大会常务委员会提出报告，提请自治州人民代表大会下次会议审议"⟩
theorem rule_073362df1073_29 (e : Evidence) :
    review check_073362df1073_29 e = .entryMet ↔ entryConditions check_073362df1073_29 e :=
  entry_iff check_073362df1073_29 e
example : tests check_073362df1073_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
