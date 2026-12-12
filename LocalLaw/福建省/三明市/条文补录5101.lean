import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对涉及的合法性问题和重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_098a6b3f1848_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对涉及的合法性问题和重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_098a6b3f1848_26 (e : Evidence) :
    review check_098a6b3f1848_26 e = .entryMet ↔ entryConditions check_098a6b3f1848_26 e :=
  entry_iff check_098a6b3f1848_26 e
example : tests check_098a6b3f1848_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第四十三条（节选）　列入常务委员会会议议程的法规案，在交付表决前，常务委员会组成人员认为仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会或者有关专门委员会进一步审议。
议程及表决前阶段核对
-/
def check_098a6b3f1848_43 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "常务委员会组成人员认为仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会或者有关专门委员会进一步审议"⟩
theorem rule_098a6b3f1848_43 (e : Evidence) :
    review check_098a6b3f1848_43 e = .entryMet ↔ entryConditions check_098a6b3f1848_43 e :=
  entry_iff check_098a6b3f1848_43 e
example : tests check_098a6b3f1848_43 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
