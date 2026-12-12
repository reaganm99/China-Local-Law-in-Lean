import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十八条（节选）　列入自治州人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_5618bb46c001_18 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_5618bb46c001_18 (e : Evidence) :
    review check_5618bb46c001_18 e = .entryMet ↔ entryConditions check_5618bb46c001_18 e :=
  entry_iff check_5618bb46c001_18 e
example : tests check_5618bb46c001_18 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十九条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_5618bb46c001_19 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_5618bb46c001_19 (e : Evidence) :
    review check_5618bb46c001_19 e = .entryMet ↔ entryConditions check_5618bb46c001_19 e :=
  entry_iff check_5618bb46c001_19 e
example : tests check_5618bb46c001_19 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二十七条（节选）　列入常务委员会会议议程的法规案，一般应当经过两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_5618bb46c001_27 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_5618bb46c001_27 (e : Evidence) :
    review check_5618bb46c001_27 e = .entryMet ↔ entryConditions check_5618bb46c001_27 e :=
  entry_iff check_5618bb46c001_27 e
example : tests check_5618bb46c001_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十四条（节选）　列入会议议程的议案，在交付表决以前提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
会议议程入口核对
-/
def check_6c7a4130b23d_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在交付表决以前提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止"⟩
theorem rule_6c7a4130b23d_34 (e : Evidence) :
    review check_6c7a4130b23d_34 e = .entryMet ↔ entryConditions check_6c7a4130b23d_34 e :=
  entry_iff check_6c7a4130b23d_34 e
example : tests check_6c7a4130b23d_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十五条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治州人民代表大会常务委员会在本次大会闭会后审议决定。
会议议程入口核对
-/
def check_6c7a4130b23d_35 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治州人民代表大会常务委员会在本次大会闭会后审议决定"⟩
theorem rule_6c7a4130b23d_35 (e : Evidence) :
    review check_6c7a4130b23d_35 e = .entryMet ↔ entryConditions check_6c7a4130b23d_35 e :=
  entry_iff check_6c7a4130b23d_35 e
example : tests check_6c7a4130b23d_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
