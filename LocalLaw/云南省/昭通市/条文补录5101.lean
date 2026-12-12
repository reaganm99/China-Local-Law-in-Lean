import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_c0867edde735_22 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_c0867edde735_22 (e : Evidence) :
    review check_c0867edde735_22 e = .entryMet ↔ entryConditions check_c0867edde735_22 e :=
  entry_iff check_c0867edde735_22 e
example : tests check_c0867edde735_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团和有关委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_c0867edde735_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团和有关委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_c0867edde735_23 (e : Evidence) :
    review check_c0867edde735_23 e = .entryMet ↔ entryConditions check_c0867edde735_23 e :=
  entry_iff check_c0867edde735_23 e
example : tests check_c0867edde735_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过2年没有再次列入常务委员会会议议程的，由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_c0867edde735_44 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "自主任会议决定搁置审议或者暂不付表决之日起，经过2年没有再次列入常务委员会会议议程的，由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_c0867edde735_44 (e : Evidence) :
    review check_c0867edde735_44 e = .entryMet ↔ entryConditions check_c0867edde735_44 e :=
  entry_iff check_c0867edde735_44 e
example : tests check_c0867edde735_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
