import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_0230585ca992_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_0230585ca992_26 (e : Evidence) :
    review check_0230585ca992_26 e = .entryMet ↔ entryConditions check_0230585ca992_26 e :=
  entry_iff check_0230585ca992_26 e
example : tests check_0230585ca992_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，由法制委员会根据常务委员会组成人员、有关专门委员会的审议意见和各方面提出的意见，对法规案进行统一审议，提出修改情况的汇报或者审议结果的报告和法规草案修改稿，对重要的不同意见应当在汇报或者审议结果报告中予以说明。
会议议程入口核对
-/
def check_0230585ca992_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由法制委员会根据常务委员会组成人员、有关专门委员会的审议意见和各方面提出的意见，对法规案进行统一审议，提出修改情况的汇报或者审议结果的报告和法规草案修改稿，对重要的不同意见应当在汇报或者审议结果报告中予以说明"⟩
theorem rule_0230585ca992_35 (e : Evidence) :
    review check_0230585ca992_35 e = .entryMet ↔ entryConditions check_0230585ca992_35 e :=
  entry_iff check_0230585ca992_35 e
example : tests check_0230585ca992_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_0230585ca992_37 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当书面说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止"⟩
theorem rule_0230585ca992_37 (e : Evidence) :
    review check_0230585ca992_37 e = .entryMet ↔ entryConditions check_0230585ca992_37 e :=
  entry_iff check_0230585ca992_37 e
example : tests check_0230585ca992_37 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
