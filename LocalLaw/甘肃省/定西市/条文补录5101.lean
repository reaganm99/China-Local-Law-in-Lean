import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向大会主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经大会主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_fe4c05c628f2_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向大会主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经大会主席团会议审议通过后，印发会议"⟩
theorem rule_fe4c05c628f2_24 (e : Evidence) :
    review check_fe4c05c628f2_24 e = .entryMet ↔ entryConditions check_fe4c05c628f2_24 e :=
  entry_iff check_fe4c05c628f2_24 e
example : tests check_fe4c05c628f2_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四十一条（节选）　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，并根据需要，印发市人民代表大会常务委员会会议。
会议议程入口核对
-/
def check_fe4c05c628f2_41 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .regulation, false, "市人民代表大会常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，并根据需要，印发市人民代表大会常务委员会会议"⟩
theorem rule_fe4c05c628f2_41 (e : Evidence) :
    review check_fe4c05c628f2_41 e = .entryMet ↔ entryConditions check_fe4c05c628f2_41 e :=
  entry_iff check_fe4c05c628f2_41 e
example : tests check_fe4c05c628f2_41 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第四十二条（节选）　列入市人民代表大会常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经市人民代表大会常务委员会主任会议同意，并向市人民代表大会常务委员会会议报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_fe4c05c628f2_42 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经市人民代表大会常务委员会主任会议同意，并向市人民代表大会常务委员会会议报告，对该法规案的审议即行终止"⟩
theorem rule_fe4c05c628f2_42 (e : Evidence) :
    review check_fe4c05c628f2_42 e = .entryMet ↔ entryConditions check_fe4c05c628f2_42 e :=
  entry_iff check_fe4c05c628f2_42 e
example : tests check_fe4c05c628f2_42 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
