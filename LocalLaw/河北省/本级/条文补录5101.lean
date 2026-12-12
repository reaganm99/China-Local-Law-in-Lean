import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十九条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案机关或者提案人要求撤回的，应当书面提出，经主任会议同意，并向常务委员会报告，对该议案的审议或者审查，即行终止。
议程及表决前阶段核对
-/
def check_f3694bfb8133_29 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提案机关或者提案人要求撤回的，应当书面提出，经主任会议同意，并向常务委员会报告，对该议案的审议或者审查，即行终止"⟩
theorem rule_f3694bfb8133_29 (e : Evidence) :
    review check_f3694bfb8133_29 e = .entryMet ↔ entryConditions check_f3694bfb8133_29 e :=
  entry_iff check_f3694bfb8133_29 e
example : tests check_f3694bfb8133_29 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十六条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_e331197abdc3_36 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_e331197abdc3_36 (e : Evidence) :
    review check_e331197abdc3_36 e = .entryMet ↔ entryConditions check_e331197abdc3_36 e :=
  entry_iff check_e331197abdc3_36 e
example : tests check_e331197abdc3_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第三十一条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_acb76ce5812d_31 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_acb76ce5812d_31 (e : Evidence) :
    review check_acb76ce5812d_31 e = .entryMet ↔ entryConditions check_acb76ce5812d_31 e :=
  entry_iff check_acb76ce5812d_31 e
example : tests check_acb76ce5812d_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十八条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_acb76ce5812d_48 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_acb76ce5812d_48 (e : Evidence) :
    review check_acb76ce5812d_48 e = .entryMet ↔ entryConditions check_acb76ce5812d_48 e :=
  entry_iff check_acb76ce5812d_48 e
example : tests check_acb76ce5812d_48 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
