import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_1da5582e4105_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_1da5582e4105_23 (e : Evidence) :
    review check_1da5582e4105_23 e = .entryMet ↔ entryConditions check_1da5582e4105_23 e :=
  entry_iff check_1da5582e4105_23 e
example : tests check_1da5582e4105_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，因各方面对该法规案的必要性、可行性等重大问题存在较大意见分歧的，由主任会议决定，可以搁置审议。
会议议程入口核对
-/
def check_1da5582e4105_44 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对该法规案的必要性、可行性等重大问题存在较大意见分歧的，由主任会议决定，可以搁置审议"⟩
theorem rule_1da5582e4105_44 (e : Evidence) :
    review check_1da5582e4105_44 e = .entryMet ↔ entryConditions check_1da5582e4105_44 e :=
  entry_iff check_1da5582e4105_44 e
example : tests check_1da5582e4105_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
