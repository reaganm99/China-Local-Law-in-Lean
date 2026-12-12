import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_5754e60f6ea6_11 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_5754e60f6ea6_11 (e : Evidence) :
    review check_5754e60f6ea6_11 e = .entryMet ↔ entryConditions check_5754e60f6ea6_11 e :=
  entry_iff check_5754e60f6ea6_11 e
example : tests check_5754e60f6ea6_11 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第十二条（节选）　列入市人民代表大会会议议程的地方性法规案，由常务委员会法制工作委员会根据各代表团、有关专门委员会的审议意见进行修改，再由法制委员会对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_5754e60f6ea6_12 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由常务委员会法制工作委员会根据各代表团、有关专门委员会的审议意见进行修改，再由法制委员会对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_5754e60f6ea6_12 (e : Evidence) :
    review check_5754e60f6ea6_12 e = .entryMet ↔ entryConditions check_5754e60f6ea6_12 e :=
  entry_iff check_5754e60f6ea6_12 e
example : tests check_5754e60f6ea6_12 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
