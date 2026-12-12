import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会根据各代表团和市人民代表大会有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_0c81645cd16c_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会根据各代表团和市人民代表大会有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_0c81645cd16c_26 (e : Evidence) :
    review check_0c81645cd16c_26 e = .entryMet ↔ entryConditions check_0c81645cd16c_26 e :=
  entry_iff check_0c81645cd16c_26 e
example : tests check_0c81645cd16c_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向市人民代表大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_0c81645cd16c_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向市人民代表大会报告，对该法规案的审议即行终止"⟩
theorem rule_0c81645cd16c_29 (e : Evidence) :
    review check_0c81645cd16c_29 e = .entryMet ↔ entryConditions check_0c81645cd16c_29 e :=
  entry_iff check_0c81645cd16c_29 e
example : tests check_0c81645cd16c_29 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_0c81645cd16c_33 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经三次常务委员会会议审议后交付表决"⟩
theorem rule_0c81645cd16c_33 (e : Evidence) :
    review check_0c81645cd16c_33 e = .entryMet ↔ entryConditions check_0c81645cd16c_33 e :=
  entry_iff check_0c81645cd16c_33 e
example : tests check_0c81645cd16c_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
