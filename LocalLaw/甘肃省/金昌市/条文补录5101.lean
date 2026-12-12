import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见或者常务委员会有关工作机构的研究意见，对法规案进行统一审议并提出审议结果报告和法规草案表决稿，经主席团会议讨论通过后，印发会议。
会议议程入口核对
-/
def check_a7ab5fc4ae73_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见或者常务委员会有关工作机构的研究意见，对法规案进行统一审议并提出审议结果报告和法规草案表决稿，经主席团会议讨论通过后，印发会议"⟩
theorem rule_a7ab5fc4ae73_28 (e : Evidence) :
    review check_a7ab5fc4ae73_28 e = .entryMet ↔ entryConditions check_a7ab5fc4ae73_28 e :=
  entry_iff check_a7ab5fc4ae73_28 e
example : tests check_a7ab5fc4ae73_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
