import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第十九条（节选）　列入自治州人民代表大会会议议程的法规案，由有关委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_0a63a0d2974e_19 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0a63a0d2974e_19 (e : Evidence) :
    review check_0a63a0d2974e_19 e = .entryMet ↔ entryConditions check_0a63a0d2974e_19 e :=
  entry_iff check_0a63a0d2974e_19 e
example : tests check_0a63a0d2974e_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第二十条（节选）　列入自治州人民代表大会会议议程的法规案，由法制和监察司法委员会根据各代表团和有关委员会的审议意见进行统一审议，向主席团作审议结果的报告，提出法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团审议通过后，印发会议。
会议议程入口核对
-/
def check_0a63a0d2974e_20 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由法制和监察司法委员会根据各代表团和有关委员会的审议意见进行统一审议，向主席团作审议结果的报告，提出法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团审议通过后，印发会议"⟩
theorem rule_0a63a0d2974e_20 (e : Evidence) :
    review check_0a63a0d2974e_20 e = .entryMet ↔ entryConditions check_0a63a0d2974e_20 e :=
  entry_iff check_0a63a0d2974e_20 e
example : tests check_0a63a0d2974e_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第二十二条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_0a63a0d2974e_22 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_0a63a0d2974e_22 (e : Evidence) :
    review check_0a63a0d2974e_22 e = .entryMet ↔ entryConditions check_0a63a0d2974e_22 e :=
  entry_iff check_0a63a0d2974e_22 e
example : tests check_0a63a0d2974e_22 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，相关政策有重大调整、法律法规有重大修改的，各方面对制定法规必要性、可行性等重大问题存在较大意见分歧的，经主任会议决定，可以搁置审议或者暂不付表决，满两年后没有再次列入常务委员会会议议程的，主任会议同意后向常务委员会报告，法规案终止审议；
会议议程入口核对
-/
def check_0a63a0d2974e_36 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "相关政策有重大调整、法律法规有重大修改的，各方面对制定法规必要性、可行性等重大问题存在较大意见分歧的，经主任会议决定，可以搁置审议或者暂不付表决，满两年后没有再次列入常务委员会会议议程的，主任会议同意后向常务委员会报告，法规案终止审议"⟩
theorem rule_0a63a0d2974e_36 (e : Evidence) :
    review check_0a63a0d2974e_36 e = .entryMet ↔ entryConditions check_0a63a0d2974e_36 e :=
  entry_iff check_0a63a0d2974e_36 e
example : tests check_0a63a0d2974e_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
