import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向大会主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_a86f31bf00d7_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向大会主席团提出审议意见，并印发会议"⟩
theorem rule_a86f31bf00d7_30 (e : Evidence) :
    review check_a86f31bf00d7_30 e = .entryMet ↔ entryConditions check_a86f31bf00d7_30 e :=
  entry_iff check_a86f31bf00d7_30 e
example : tests check_a86f31bf00d7_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十九条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，由主任会议决定，可以经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_a86f31bf00d7_39 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "各方面的意见比较一致的，由主任会议决定，可以经两次常务委员会会议审议后交付表决"⟩
theorem rule_a86f31bf00d7_39 (e : Evidence) :
    review check_a86f31bf00d7_39 e = .entryMet ↔ entryConditions check_a86f31bf00d7_39 e :=
  entry_iff check_a86f31bf00d7_39 e
example : tests check_a86f31bf00d7_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者作部分修改，且各方面的意见比较一致，或者遇有紧急情形的，由主任会议决定，可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_a86f31bf00d7_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者作部分修改，且各方面的意见比较一致，或者遇有紧急情形的，由主任会议决定，可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_a86f31bf00d7_40 (e : Evidence) :
    review check_a86f31bf00d7_40 e = .entryMet ↔ entryConditions check_a86f31bf00d7_40 e :=
  entry_iff check_a86f31bf00d7_40 e
example : tests check_a86f31bf00d7_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十五条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_a86f31bf00d7_45 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_a86f31bf00d7_45 (e : Evidence) :
    review check_a86f31bf00d7_45 e = .entryMet ↔ entryConditions check_a86f31bf00d7_45 e :=
  entry_iff check_a86f31bf00d7_45 e
example : tests check_a86f31bf00d7_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十七条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当由提案人向主任会议说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_a86f31bf00d7_47 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当由提案人向主任会议说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_a86f31bf00d7_47 (e : Evidence) :
    review check_a86f31bf00d7_47 e = .entryMet ↔ entryConditions check_a86f31bf00d7_47 e :=
  entry_iff check_a86f31bf00d7_47 e
example : tests check_a86f31bf00d7_47 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
