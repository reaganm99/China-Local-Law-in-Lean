import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十九条（节选）　列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，全体会议同意，可以暂不付表决，交有关专门委员会或者常务委员会办事机构进一步审议和研究，提出审议报告，报主任会议研究决定。
会议议程入口核对
-/
def check_9873515ea450_29 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "在审议中有重大问题需要进一步研究的，经主任会议提出，全体会议同意，可以暂不付表决，交有关专门委员会或者常务委员会办事机构进一步审议和研究，提出审议报告，报主任会议研究决定"⟩
theorem rule_9873515ea450_29 (e : Evidence) :
    review check_9873515ea450_29 e = .entryMet ↔ entryConditions check_9873515ea450_29 e :=
  entry_iff check_9873515ea450_29 e
example : tests check_9873515ea450_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三十四条（节选）　列入会议议程的议案，有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_ba56b5dabdff_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_ba56b5dabdff_34 (e : Evidence) :
    review check_ba56b5dabdff_34 e = .entryMet ↔ entryConditions check_ba56b5dabdff_34 e :=
  entry_iff check_ba56b5dabdff_34 e
example : tests check_ba56b5dabdff_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十五条（节选）　列入代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_3808b0159140_15 : Rule :=
  ⟨"代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_3808b0159140_15 (e : Evidence) :
    review check_3808b0159140_15 e = .entryMet ↔ entryConditions check_3808b0159140_15 e :=
  entry_iff check_3808b0159140_15 e
example : tests check_3808b0159140_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十六条（节选）　列入代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议通过后，印发会议。
会议议程入口核对
-/
def check_3808b0159140_16 : Rule :=
  ⟨"代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议通过后，印发会议"⟩
theorem rule_3808b0159140_16 (e : Evidence) :
    review check_3808b0159140_16 e = .entryMet ↔ entryConditions check_3808b0159140_16 e :=
  entry_iff check_3808b0159140_16 e
example : tests check_3808b0159140_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第十八条（节选）　列入代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_3808b0159140_18 : Rule :=
  ⟨"代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_3808b0159140_18 (e : Evidence) :
    review check_3808b0159140_18 e = .entryMet ↔ entryConditions check_3808b0159140_18 e :=
  entry_iff check_3808b0159140_18 e
example : tests check_3808b0159140_18 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十五条（节选）　列入常务委员会会议议程的法规案，应当在常务委员会会议举行的１５日前，将法规草案和说明以及其他有关资料报常务委员会；
会议议程入口核对
-/
def check_3808b0159140_25 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "应当在常务委员会会议举行的１５日前，将法规草案和说明以及其他有关资料报常务委员会"⟩
theorem rule_3808b0159140_25 (e : Evidence) :
    review check_3808b0159140_25 e = .entryMet ↔ entryConditions check_3808b0159140_25 e :=
  entry_iff check_3808b0159140_25 e
example : tests check_3808b0159140_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作委员会应当收集整理分组会议审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_3808b0159140_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作委员会应当收集整理分组会议审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_3808b0159140_35 (e : Evidence) :
    review check_3808b0159140_35 e = .entryMet ↔ entryConditions check_3808b0159140_35 e :=
  entry_iff check_3808b0159140_35 e
example : tests check_3808b0159140_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
