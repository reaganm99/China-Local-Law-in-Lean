import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿。
会议议程入口核对
-/
def check_ccda66aa0b63_22 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿"⟩
theorem rule_ccda66aa0b63_22 (e : Evidence) :
    review check_ccda66aa0b63_22 e = .entryMet ↔ entryConditions check_ccda66aa0b63_22 e :=
  entry_iff check_ccda66aa0b63_22 e
example : tests check_ccda66aa0b63_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十条（节选）　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会常务委员会法制工作机构应当收集整理分组或全体会议审议的意见和各方面提出的意见以及其他有关资料，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_ccda66aa0b63_40 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .regulation, false, "市人民代表大会常务委员会法制工作机构应当收集整理分组或全体会议审议的意见和各方面提出的意见以及其他有关资料，并根据需要，印发常务委员会会议"⟩
theorem rule_ccda66aa0b63_40 (e : Evidence) :
    review check_ccda66aa0b63_40 e = .entryMet ↔ entryConditions check_ccda66aa0b63_40 e :=
  entry_iff check_ccda66aa0b63_40 e
example : tests check_ccda66aa0b63_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十二条（节选）　列入市人民代表大会常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_ccda66aa0b63_42 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止"⟩
theorem rule_ccda66aa0b63_42 (e : Evidence) :
    review check_ccda66aa0b63_42 e = .entryMet ↔ entryConditions check_ccda66aa0b63_42 e :=
  entry_iff check_ccda66aa0b63_42 e
example : tests check_ccda66aa0b63_42 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
