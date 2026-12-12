import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第二十条（节选）　列入自治州人民代表大会会议议程的法规案，由有关委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_888f755b0196_20 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_888f755b0196_20 (e : Evidence) :
    review check_888f755b0196_20 e = .entryMet ↔ entryConditions check_888f755b0196_20 e :=
  entry_iff check_888f755b0196_20 e
example : tests check_888f755b0196_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第二十一条（节选）　列入自治州人民代表大会会议议程的法规案，由自治州人民代表大会法制和监察司法委员会（以下简称法制和监察司法委员会）根据各代表团和有关委员会的审议意见对法规草案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_888f755b0196_21 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由自治州人民代表大会法制和监察司法委员会（以下简称法制和监察司法委员会）根据各代表团和有关委员会的审议意见对法规草案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_888f755b0196_21 (e : Evidence) :
    review check_888f755b0196_21 e = .entryMet ↔ entryConditions check_888f755b0196_21 e :=
  entry_iff check_888f755b0196_21 e
example : tests check_888f755b0196_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第二十二条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_888f755b0196_22 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_888f755b0196_22 (e : Evidence) :
    review check_888f755b0196_22 e = .entryMet ↔ entryConditions check_888f755b0196_22 e :=
  entry_iff check_888f755b0196_22 e
example : tests check_888f755b0196_22 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第三十八条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_888f755b0196_38 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_888f755b0196_38 (e : Evidence) :
    review check_888f755b0196_38 e = .entryMet ↔ entryConditions check_888f755b0196_38 e :=
  entry_iff check_888f755b0196_38 e
example : tests check_888f755b0196_38 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由有关委员会或者法制和监察司法委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_888f755b0196_41 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由有关委员会或者法制和监察司法委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_888f755b0196_41 (e : Evidence) :
    review check_888f755b0196_41 e = .entryMet ↔ entryConditions check_888f755b0196_41 e :=
  entry_iff check_888f755b0196_41 e
example : tests check_888f755b0196_41 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
