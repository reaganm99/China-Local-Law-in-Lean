import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十五条（节选）　列入市人民代表大会会议议程的地方性法规案，主席团可以交市人民代表大会有关的专门委员会审议，提出审议意见，并印发会议。
会议议程入口核对
-/
def check_e412f7978218_15 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "主席团可以交市人民代表大会有关的专门委员会审议，提出审议意见，并印发会议"⟩
theorem rule_e412f7978218_15 (e : Evidence) :
    review check_e412f7978218_15 e = .entryMet ↔ entryConditions check_e412f7978218_15 e :=
  entry_iff check_e412f7978218_15 e
example : tests check_e412f7978218_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第二十九条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_e412f7978218_29 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_e412f7978218_29 (e : Evidence) :
    review check_e412f7978218_29 e = .entryMet ↔ entryConditions check_e412f7978218_29 e :=
  entry_iff check_e412f7978218_29 e
example : tests check_e412f7978218_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
