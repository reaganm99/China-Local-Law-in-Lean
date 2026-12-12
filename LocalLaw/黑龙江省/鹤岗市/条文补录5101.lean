import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_b2cfa1cf6481_35 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_b2cfa1cf6481_35 (e : Evidence) :
    review check_b2cfa1cf6481_35 e = .entryMet ↔ entryConditions check_b2cfa1cf6481_35 e :=
  entry_iff check_b2cfa1cf6481_35 e
example : tests check_b2cfa1cf6481_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十六条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_b2cfa1cf6481_36 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_b2cfa1cf6481_36 (e : Evidence) :
    review check_b2cfa1cf6481_36 e = .entryMet ↔ entryConditions check_b2cfa1cf6481_36 e :=
  entry_iff check_b2cfa1cf6481_36 e
example : tests check_b2cfa1cf6481_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，应当在会议举行的15日前将地方性法规案发给常务委员会组成人员。
会议议程入口核对
-/
def check_b2cfa1cf6481_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "应当在会议举行的15日前将地方性法规案发给常务委员会组成人员"⟩
theorem rule_b2cfa1cf6481_42 (e : Evidence) :
    review check_b2cfa1cf6481_42 e = .entryMet ↔ entryConditions check_b2cfa1cf6481_42 e :=
  entry_iff check_b2cfa1cf6481_42 e
example : tests check_b2cfa1cf6481_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十五条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_b2cfa1cf6481_45 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后交付表决"⟩
theorem rule_b2cfa1cf6481_45 (e : Evidence) :
    review check_b2cfa1cf6481_45 e = .entryMet ↔ entryConditions check_b2cfa1cf6481_45 e :=
  entry_iff check_b2cfa1cf6481_45 e
example : tests check_b2cfa1cf6481_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
