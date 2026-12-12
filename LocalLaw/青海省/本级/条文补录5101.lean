import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十一条（节选）　列入省人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_e847b4816944_21 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_e847b4816944_21 (e : Evidence) :
    review check_e847b4816944_21 e = .entryMet ↔ entryConditions check_e847b4816944_21 e :=
  entry_iff check_e847b4816944_21 e
example : tests check_e847b4816944_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十二条（节选）　列入省人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_e847b4816944_22 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_e847b4816944_22 (e : Evidence) :
    review check_e847b4816944_22 e = .entryMet ↔ entryConditions check_e847b4816944_22 e :=
  entry_iff check_e847b4816944_22 e
example : tests check_e847b4816944_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十五条（节选）　列入省人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_e847b4816944_25 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_e847b4816944_25 (e : Evidence) :
    review check_e847b4816944_25 e = .entryMet ↔ entryConditions check_e847b4816944_25 e :=
  entry_iff check_e847b4816944_25 e
example : tests check_e847b4816944_25 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十条（节选）　列入常务委员会会议议程的议案，由主任会议根据审议情况，决定是否提交表决。
会议议程入口核对
-/
def check_e2000a668a9f_30 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由主任会议根据审议情况，决定是否提交表决"⟩
theorem rule_e2000a668a9f_30 (e : Evidence) :
    review check_e2000a668a9f_30 e = .entryMet ↔ entryConditions check_e2000a668a9f_30 e :=
  entry_iff check_e2000a668a9f_30 e
example : tests check_e2000a668a9f_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第三十条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_b84ce2eb02a2_30 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_b84ce2eb02a2_30 (e : Evidence) :
    review check_b84ce2eb02a2_30 e = .entryMet ↔ entryConditions check_b84ce2eb02a2_30 e :=
  entry_iff check_b84ce2eb02a2_30 e
example : tests check_b84ce2eb02a2_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十四条（节选）　列入会议议程的议案，在交付大会表决前，提出议案的代表要求撤回的，经主席团同意，会议对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_934efe060df5_14 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提出议案的代表要求撤回的，经主席团同意，会议对该议案的审议即行终止"⟩
theorem rule_934efe060df5_14 (e : Evidence) :
    review check_934efe060df5_14 e = .entryMet ↔ entryConditions check_934efe060df5_14 e :=
  entry_iff check_934efe060df5_14 e
example : tests check_934efe060df5_14 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
