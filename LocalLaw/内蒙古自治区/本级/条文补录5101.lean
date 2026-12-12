import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十二条（节选）　列入自治区人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿；
会议议程入口核对
-/
def check_da16ed88b4cb_22 : Rule :=
  ⟨"自治区人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿"⟩
theorem rule_da16ed88b4cb_22 (e : Evidence) :
    review check_da16ed88b4cb_22 e = .entryMet ↔ entryConditions check_da16ed88b4cb_22 e :=
  entry_iff check_da16ed88b4cb_22 e
example : tests check_da16ed88b4cb_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后即交付表决，也可以在下次常务委员会会议上交付表决；
会议议程入口核对
-/
def check_da16ed88b4cb_32 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后即交付表决，也可以在下次常务委员会会议上交付表决"⟩
theorem rule_da16ed88b4cb_32 (e : Evidence) :
    review check_da16ed88b4cb_32 e = .entryMet ↔ entryConditions check_da16ed88b4cb_32 e :=
  entry_iff check_da16ed88b4cb_32 e
example : tests check_da16ed88b4cb_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当收集整理各方面提出的意见以及其他有关资料，印发常务委员会主任会议和法制委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_da16ed88b4cb_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会有关工作机构应当收集整理各方面提出的意见以及其他有关资料，印发常务委员会主任会议和法制委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_da16ed88b4cb_42 (e : Evidence) :
    review check_da16ed88b4cb_42 e = .entryMet ↔ entryConditions check_da16ed88b4cb_42 e :=
  entry_iff check_da16ed88b4cb_42 e
example : tests check_da16ed88b4cb_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十一条（节选）　列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，常务委员会会议同意，可以暂不付表决，交有关的专门委员会或者工作委员会调查研究，向下一次或者以后的常务委员会会议提出报告。
会议议程入口核对
-/
def check_b034799a37f9_21 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "在审议中有重大问题需要进一步研究的，经主任会议提出，常务委员会会议同意，可以暂不付表决，交有关的专门委员会或者工作委员会调查研究，向下一次或者以后的常务委员会会议提出报告"⟩
theorem rule_b034799a37f9_21 (e : Evidence) :
    review check_b034799a37f9_21 e = .entryMet ↔ entryConditions check_b034799a37f9_21 e :=
  entry_iff check_b034799a37f9_21 e
example : tests check_b034799a37f9_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十二条（节选）　列入常务委员会会议议程的议案，在交付表决前，提议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_b034799a37f9_22 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_b034799a37f9_22 (e : Evidence) :
    review check_b034799a37f9_22 e = .entryMet ↔ entryConditions check_b034799a37f9_22 e :=
  entry_iff check_b034799a37f9_22 e
example : tests check_b034799a37f9_22 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十四条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下一次会议备案，或者提请自治区人民代表大会下一次会议审议。
会议议程入口核对
-/
def check_f3c0ede61e6b_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下一次会议备案，或者提请自治区人民代表大会下一次会议审议"⟩
theorem rule_f3c0ede61e6b_34 (e : Evidence) :
    review check_f3c0ede61e6b_34 e = .entryMet ↔ entryConditions check_f3c0ede61e6b_34 e :=
  entry_iff check_f3c0ede61e6b_34 e
example : tests check_f3c0ede61e6b_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十五条（节选）　列入会议议程的议案，在交付表决前，提议案机关、提议案人要求撤回的，经主席团同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_f3c0ede61e6b_35 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提议案机关、提议案人要求撤回的，经主席团同意，对该议案的审议即行终止"⟩
theorem rule_f3c0ede61e6b_35 (e : Evidence) :
    review check_f3c0ede61e6b_35 e = .entryMet ↔ entryConditions check_f3c0ede61e6b_35 e :=
  entry_iff check_f3c0ede61e6b_35 e
example : tests check_f3c0ede61e6b_35 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十四条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权本级人民代表大会常务委员会审议决定，并报人民代表大会下一次会议备案或者提请人民代表大会下一次会议审议。
会议议程入口核对
-/
def check_b0bcb7d13d80_24 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权本级人民代表大会常务委员会审议决定，并报人民代表大会下一次会议备案或者提请人民代表大会下一次会议审议"⟩
theorem rule_b0bcb7d13d80_24 (e : Evidence) :
    review check_b0bcb7d13d80_24 e = .entryMet ↔ entryConditions check_b0bcb7d13d80_24 e :=
  entry_iff check_b0bcb7d13d80_24 e
example : tests check_b0bcb7d13d80_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十六条（节选）　列入会议议程的议案，在交付表决前，提议案机关、提议案人要求撤回的，经主席团同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_b0bcb7d13d80_26 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提议案机关、提议案人要求撤回的，经主席团同意，对该议案的审议即行终止"⟩
theorem rule_b0bcb7d13d80_26 (e : Evidence) :
    review check_b0bcb7d13d80_26 e = .entryMet ↔ entryConditions check_b0bcb7d13d80_26 e :=
  entry_iff check_b0bcb7d13d80_26 e
example : tests check_b0bcb7d13d80_26 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
