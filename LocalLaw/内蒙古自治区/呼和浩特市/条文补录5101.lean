import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见，应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_6d9f1df4566d_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见，应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_6d9f1df4566d_25 (e : Evidence) :
    review check_6d9f1df4566d_25 e = .entryMet ↔ entryConditions check_6d9f1df4566d_25 e :=
  entry_iff check_6d9f1df4566d_25 e
example : tests check_6d9f1df4566d_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十条（节选）　列入常务委员会会议议程的议案，在交付表决前，提议案机关或者提议案的常务委员会组成人员要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_225dcff0277c_20 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提议案机关或者提议案的常务委员会组成人员要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_225dcff0277c_20 (e : Evidence) :
    review check_225dcff0277c_20 e = .entryMet ↔ entryConditions check_225dcff0277c_20 e :=
  entry_iff check_225dcff0277c_20 e
example : tests check_225dcff0277c_20 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十一条（节选）　列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任会议提出建议，常务委员会会议同意，可以暂不付表决，交由有关专门委员会进一步审议并提出报告，经主任会议决定是否提请下次常务委员会会议审议。
会议议程入口核对
-/
def check_225dcff0277c_21 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "在审议中有重大问题需要进一步研究的，经主任会议提出建议，常务委员会会议同意，可以暂不付表决，交由有关专门委员会进一步审议并提出报告，经主任会议决定是否提请下次常务委员会会议审议"⟩
theorem rule_225dcff0277c_21 (e : Evidence) :
    review check_225dcff0277c_21 e = .entryMet ↔ entryConditions check_225dcff0277c_21 e :=
  entry_iff check_225dcff0277c_21 e
example : tests check_225dcff0277c_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三十三条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下一次会议备案或者提请市人民代表大会下一次会议审议。
会议议程入口核对
-/
def check_c55ad1cb84af_33 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下一次会议备案或者提请市人民代表大会下一次会议审议"⟩
theorem rule_c55ad1cb84af_33 (e : Evidence) :
    review check_c55ad1cb84af_33 e = .entryMet ↔ entryConditions check_c55ad1cb84af_33 e :=
  entry_iff check_c55ad1cb84af_33 e
example : tests check_c55ad1cb84af_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三十四条（节选）　列入会议议程的议案，在交付表决前，提议案单位、提议案人要求撤回的，经主席团同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_c55ad1cb84af_34 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提议案单位、提议案人要求撤回的，经主席团同意，对该议案的审议即行终止"⟩
theorem rule_c55ad1cb84af_34 (e : Evidence) :
    review check_c55ad1cb84af_34 e = .entryMet ↔ entryConditions check_c55ad1cb84af_34 e :=
  entry_iff check_c55ad1cb84af_34 e
example : tests check_c55ad1cb84af_34 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
