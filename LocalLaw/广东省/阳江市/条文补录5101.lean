import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_39c4f781ddd1_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_39c4f781ddd1_28 (e : Evidence) :
    review check_39c4f781ddd1_28 e = .entryMet ↔ entryConditions check_39c4f781ddd1_28 e :=
  entry_iff check_39c4f781ddd1_28 e
example : tests check_39c4f781ddd1_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团、有关的专门委员会的审议意见和其他方面的意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_39c4f781ddd1_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团、有关的专门委员会的审议意见和其他方面的意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_39c4f781ddd1_29 (e : Evidence) :
    review check_39c4f781ddd1_29 e = .entryMet ↔ entryConditions check_39c4f781ddd1_29 e :=
  entry_iff check_39c4f781ddd1_29 e
example : tests check_39c4f781ddd1_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
