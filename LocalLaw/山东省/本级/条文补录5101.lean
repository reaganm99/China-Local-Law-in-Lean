import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第十八条（节选）　列入常务委员会会议议程的议案，在交付表决前，提议案机关或者提议案人要求撤回的，经常务委员会主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_0328901fc30f_18 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提议案机关或者提议案人要求撤回的，经常务委员会主任会议同意，对该议案的审议即行终止"⟩
theorem rule_0328901fc30f_18 (e : Evidence) :
    review check_0328901fc30f_18 e = .entryMet ↔ entryConditions check_0328901fc30f_18 e :=
  entry_iff check_0328901fc30f_18 e
example : tests check_0328901fc30f_18 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三十五条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_54d1c01650ec_35 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_54d1c01650ec_35 (e : Evidence) :
    review check_54d1c01650ec_35 e = .entryMet ↔ entryConditions check_54d1c01650ec_35 e :=
  entry_iff check_54d1c01650ec_35 e
example : tests check_54d1c01650ec_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十五条（节选）　列入省人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_0a3ad8d73c99_25 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0a3ad8d73c99_25 (e : Evidence) :
    review check_0a3ad8d73c99_25 e = .entryMet ↔ entryConditions check_0a3ad8d73c99_25 e :=
  entry_iff check_0a3ad8d73c99_25 e
example : tests check_0a3ad8d73c99_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十六条（节选）　列入省人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_0a3ad8d73c99_26 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_0a3ad8d73c99_26 (e : Evidence) :
    review check_0a3ad8d73c99_26 e = .entryMet ↔ entryConditions check_0a3ad8d73c99_26 e :=
  entry_iff check_0a3ad8d73c99_26 e
example : tests check_0a3ad8d73c99_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十七条（节选）　列入省人民代表大会会议议程的地方性法规案，经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿。
会议议程入口核对
-/
def check_0a3ad8d73c99_27 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_0a3ad8d73c99_27 (e : Evidence) :
    review check_0a3ad8d73c99_27 e = .entryMet ↔ entryConditions check_0a3ad8d73c99_27 e :=
  entry_iff check_0a3ad8d73c99_27 e
example : tests check_0a3ad8d73c99_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一、只作部分修改、各方面意见比较一致，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_0a3ad8d73c99_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一、只作部分修改、各方面意见比较一致，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_0a3ad8d73c99_40 (e : Evidence) :
    review check_0a3ad8d73c99_40 e = .entryMet ↔ entryConditions check_0a3ad8d73c99_40 e :=
  entry_iff check_0a3ad8d73c99_40 e
example : tests check_0a3ad8d73c99_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四十七条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_0a3ad8d73c99_47 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_0a3ad8d73c99_47 (e : Evidence) :
    review check_0a3ad8d73c99_47 e = .entryMet ↔ entryConditions check_0a3ad8d73c99_47 e :=
  entry_iff check_0a3ad8d73c99_47 e
example : tests check_0a3ad8d73c99_47 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
