import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_3cb1c0258161_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_3cb1c0258161_24 (e : Evidence) :
    review check_3cb1c0258161_24 e = .entryMet ↔ entryConditions check_3cb1c0258161_24 e :=
  entry_iff check_3cb1c0258161_24 e
example : tests check_3cb1c0258161_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_3cb1c0258161_33 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后交付表决"⟩
theorem rule_3cb1c0258161_33 (e : Evidence) :
    review check_3cb1c0258161_33 e = .entryMet ↔ entryConditions check_3cb1c0258161_33 e :=
  entry_iff check_3cb1c0258161_33 e
example : tests check_3cb1c0258161_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，有关专门委员会或者常务委员会有关工作机构应当收集整理各方面提出的意见以及其他有关资料，印发常务委员会主任会议和市人民代表大会法制委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_3cb1c0258161_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "有关专门委员会或者常务委员会有关工作机构应当收集整理各方面提出的意见以及其他有关资料，印发常务委员会主任会议和市人民代表大会法制委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_3cb1c0258161_42 (e : Evidence) :
    review check_3cb1c0258161_42 e = .entryMet ↔ entryConditions check_3cb1c0258161_42 e :=
  entry_iff check_3cb1c0258161_42 e
example : tests check_3cb1c0258161_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十八条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
议程及表决前阶段核对
-/
def check_d46332588422_38 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止"⟩
theorem rule_d46332588422_38 (e : Evidence) :
    review check_d46332588422_38 e = .entryMet ↔ entryConditions check_d46332588422_38 e :=
  entry_iff check_d46332588422_38 e
example : tests check_d46332588422_38 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
