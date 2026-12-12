import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_d5f91d80b5c7_18 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_d5f91d80b5c7_18 (e : Evidence) :
    review check_d5f91d80b5c7_18 e = .entryMet ↔ entryConditions check_d5f91d80b5c7_18 e :=
  entry_iff check_d5f91d80b5c7_18 e
example : tests check_d5f91d80b5c7_18 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二十四条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_d5f91d80b5c7_24 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_d5f91d80b5c7_24 (e : Evidence) :
    review check_d5f91d80b5c7_24 e = .entryMet ↔ entryConditions check_d5f91d80b5c7_24 e :=
  entry_iff check_d5f91d80b5c7_24 e
example : tests check_d5f91d80b5c7_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二十六条（节选）　列入常务委员会会议议程的法规案，由有关专门委员会审议或者常务委员会有关工作机构研究，向常务委员会会议提出审议或者研究意见的报告。
会议议程入口核对
-/
def check_d5f91d80b5c7_26 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由有关专门委员会审议或者常务委员会有关工作机构研究，向常务委员会会议提出审议或者研究意见的报告"⟩
theorem rule_d5f91d80b5c7_26 (e : Evidence) :
    review check_d5f91d80b5c7_26 e = .entryMet ↔ entryConditions check_d5f91d80b5c7_26 e :=
  entry_iff check_d5f91d80b5c7_26 e
example : tests check_d5f91d80b5c7_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
