import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第三十八条（节选）　列入常务委员会会议议程的议案，由主任会议提请常务委员会会议表决。
会议议程入口核对
-/
def check_31051b4ec6b7_38 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由主任会议提请常务委员会会议表决"⟩
theorem rule_31051b4ec6b7_38 (e : Evidence) :
    review check_31051b4ec6b7_38 e = .entryMet ↔ entryConditions check_31051b4ec6b7_38 e :=
  entry_iff check_31051b4ec6b7_38 e
example : tests check_31051b4ec6b7_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会有关的专门委员会进行审议，并提出审议意见。
会议议程入口核对
-/
def check_50e926db5f3d_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会有关的专门委员会进行审议，并提出审议意见"⟩
theorem rule_50e926db5f3d_23 (e : Evidence) :
    review check_50e926db5f3d_23 e = .entryMet ↔ entryConditions check_50e926db5f3d_23 e :=
  entry_iff check_50e926db5f3d_23 e
example : tests check_50e926db5f3d_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发大会全体会议。
会议议程入口核对
-/
def check_50e926db5f3d_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发大会全体会议"⟩
theorem rule_50e926db5f3d_24 (e : Evidence) :
    review check_50e926db5f3d_24 e = .entryMet ↔ entryConditions check_50e926db5f3d_24 e :=
  entry_iff check_50e926db5f3d_24 e
example : tests check_50e926db5f3d_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
