import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，并向主席团提出审议意见，印发会议。
会议议程入口核对
-/
def check_ed9f88aacf0d_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，并向主席团提出审议意见，印发会议"⟩
theorem rule_ed9f88aacf0d_26 (e : Evidence) :
    review check_ed9f88aacf0d_26 e = .entryMet ↔ entryConditions check_ed9f88aacf0d_26 e :=
  entry_iff check_ed9f88aacf0d_26 e
example : tests check_ed9f88aacf0d_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，并向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_ed9f88aacf0d_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，并向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_ed9f88aacf0d_27 (e : Evidence) :
    review check_ed9f88aacf0d_27 e = .entryMet ↔ entryConditions check_ed9f88aacf0d_27 e :=
  entry_iff check_ed9f88aacf0d_27 e
example : tests check_ed9f88aacf0d_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
