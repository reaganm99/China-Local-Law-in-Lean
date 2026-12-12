import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_6a796ffe9ec2_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_6a796ffe9ec2_31 (e : Evidence) :
    review check_6a796ffe9ec2_31 e = .entryMet ↔ entryConditions check_6a796ffe9ec2_31 e :=
  entry_iff check_6a796ffe9ec2_31 e
example : tests check_6a796ffe9ec2_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团的审议意见、有关的专门委员会的审议意见以及其他方面的意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_6a796ffe9ec2_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团的审议意见、有关的专门委员会的审议意见以及其他方面的意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_6a796ffe9ec2_32 (e : Evidence) :
    review check_6a796ffe9ec2_32 e = .entryMet ↔ entryConditions check_6a796ffe9ec2_32 e :=
  entry_iff check_6a796ffe9ec2_32 e
example : tests check_6a796ffe9ec2_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者部分修改，各方面的意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_6a796ffe9ec2_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者部分修改，各方面的意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_6a796ffe9ec2_42 (e : Evidence) :
    review check_6a796ffe9ec2_42 e = .entryMet ↔ entryConditions check_6a796ffe9ec2_42 e :=
  entry_iff check_6a796ffe9ec2_42 e
example : tests check_6a796ffe9ec2_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十一条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_6a796ffe9ec2_51 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_6a796ffe9ec2_51 (e : Evidence) :
    review check_6a796ffe9ec2_51 e = .entryMet ↔ entryConditions check_6a796ffe9ec2_51 e :=
  entry_iff check_6a796ffe9ec2_51 e
example : tests check_6a796ffe9ec2_51 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五十三条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_6a796ffe9ec2_53 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_6a796ffe9ec2_53 (e : Evidence) :
    review check_6a796ffe9ec2_53 e = .entryMet ↔ entryConditions check_6a796ffe9ec2_53 e :=
  entry_iff check_6a796ffe9ec2_53 e
example : tests check_6a796ffe9ec2_53 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
