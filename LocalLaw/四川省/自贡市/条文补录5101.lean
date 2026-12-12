import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_ae10cae5e257_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_ae10cae5e257_27 (e : Evidence) :
    review check_ae10cae5e257_27 e = .entryMet ↔ entryConditions check_ae10cae5e257_27 e :=
  entry_iff check_ae10cae5e257_27 e
example : tests check_ae10cae5e257_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_ae10cae5e257_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_ae10cae5e257_28 (e : Evidence) :
    review check_ae10cae5e257_28 e = .entryMet ↔ entryConditions check_ae10cae5e257_28 e :=
  entry_iff check_ae10cae5e257_28 e
example : tests check_ae10cae5e257_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第三十八条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者部分修改，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_ae10cae5e257_38 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者部分修改，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议后交付表决"⟩
theorem rule_ae10cae5e257_38 (e : Evidence) :
    review check_ae10cae5e257_38 e = .entryMet ↔ entryConditions check_ae10cae5e257_38 e :=
  entry_iff check_ae10cae5e257_38 e
example : tests check_ae10cae5e257_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四十三条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会、有关的专门委员会及常务委员会工作机构，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_ae10cae5e257_43 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会、有关的专门委员会及常务委员会工作机构，并根据需要，印发常务委员会会议"⟩
theorem rule_ae10cae5e257_43 (e : Evidence) :
    review check_ae10cae5e257_43 e = .entryMet ↔ entryConditions check_ae10cae5e257_43 e :=
  entry_iff check_ae10cae5e257_43 e
example : tests check_ae10cae5e257_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四十六条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_ae10cae5e257_46 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_ae10cae5e257_46 (e : Evidence) :
    review check_ae10cae5e257_46 e = .entryMet ↔ entryConditions check_ae10cae5e257_46 e :=
  entry_iff check_ae10cae5e257_46 e
example : tests check_ae10cae5e257_46 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
