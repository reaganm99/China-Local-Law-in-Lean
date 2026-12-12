import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十七条（节选）　列入省人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_98337048664b_17 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_98337048664b_17 (e : Evidence) :
    review check_98337048664b_17 e = .entryMet ↔ entryConditions check_98337048664b_17 e :=
  entry_iff check_98337048664b_17 e
example : tests check_98337048664b_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第十八条（节选）　列入省人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_98337048664b_18 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_98337048664b_18 (e : Evidence) :
    review check_98337048664b_18 e = .entryMet ↔ entryConditions check_98337048664b_18 e :=
  entry_iff check_98337048664b_18 e
example : tests check_98337048664b_18 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_98337048664b_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_98337048664b_42 (e : Evidence) :
    review check_98337048664b_42 e = .entryMet ↔ entryConditions check_98337048664b_42 e :=
  entry_iff check_98337048664b_42 e
example : tests check_98337048664b_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十六条（节选）　列入常务委员会会议议程的议案，在交付表决前，提出议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_fce6857bffaa_26 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提出议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_fce6857bffaa_26 (e : Evidence) :
    review check_fce6857bffaa_26 e = .entryMet ↔ entryConditions check_fce6857bffaa_26 e :=
  entry_iff check_fce6857bffaa_26 e
example : tests check_fce6857bffaa_26 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十七条（节选）　列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，全体会议同意，可以暂不付表决，交有关专门委员会进一步审议和研究，提出审议报告。
会议议程入口核对
-/
def check_fce6857bffaa_27 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，全体会议同意，可以暂不付表决，交有关专门委员会进一步审议和研究，提出审议报告"⟩
theorem rule_fce6857bffaa_27 (e : Evidence) :
    review check_fce6857bffaa_27 e = .entryMet ↔ entryConditions check_fce6857bffaa_27 e :=
  entry_iff check_fce6857bffaa_27 e
example : tests check_fce6857bffaa_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十二条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_43e1d2b81e64_32 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_43e1d2b81e64_32 (e : Evidence) :
    review check_43e1d2b81e64_32 e = .entryMet ↔ entryConditions check_43e1d2b81e64_32 e :=
  entry_iff check_43e1d2b81e64_32 e
example : tests check_43e1d2b81e64_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十条（节选）　列入会议议程的议案，在交付大会表决前，提出议案的代表要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
议程及表决前阶段核对
-/
def check_fb49ccef8641_10 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提出议案的代表要求撤回的，经主席团同意，会议对该项议案的审议即行终止"⟩
theorem rule_fb49ccef8641_10 (e : Evidence) :
    review check_fb49ccef8641_10 e = .entryMet ↔ entryConditions check_fb49ccef8641_10 e :=
  entry_iff check_fb49ccef8641_10 e
example : tests check_fb49ccef8641_10 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
