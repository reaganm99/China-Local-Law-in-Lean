import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十二条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团的审议意见，对法规案进行统一审议后，向主席团提出审议结果报告和法规草案修改稿，对涉及的合法性问题以及重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_a8dc95d80edd_12 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团的审议意见，对法规案进行统一审议后，向主席团提出审议结果报告和法规草案修改稿，对涉及的合法性问题以及重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_a8dc95d80edd_12 (e : Evidence) :
    review check_a8dc95d80edd_12 e = .entryMet ↔ entryConditions check_a8dc95d80edd_12 e :=
  entry_iff check_a8dc95d80edd_12 e
example : tests check_a8dc95d80edd_12 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十八条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，并向常务委员会会议报告，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_4a0f2003a56d_28 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提案人要求撤回的，经主任会议同意，并向常务委员会会议报告，对该议案的审议即行终止"⟩
theorem rule_4a0f2003a56d_28 (e : Evidence) :
    review check_4a0f2003a56d_28 e = .entryMet ↔ entryConditions check_4a0f2003a56d_28 e :=
  entry_iff check_4a0f2003a56d_28 e
example : tests check_4a0f2003a56d_28 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
