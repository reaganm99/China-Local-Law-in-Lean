import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第三十条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_90be3d8a3bbb_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_90be3d8a3bbb_30 (e : Evidence) :
    review check_90be3d8a3bbb_30 e = .entryMet ↔ entryConditions check_90be3d8a3bbb_30 e :=
  entry_iff check_90be3d8a3bbb_30 e
example : tests check_90be3d8a3bbb_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_90be3d8a3bbb_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_90be3d8a3bbb_31 (e : Evidence) :
    review check_90be3d8a3bbb_31 e = .entryMet ↔ entryConditions check_90be3d8a3bbb_31 e :=
  entry_iff check_90be3d8a3bbb_31 e
example : tests check_90be3d8a3bbb_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十六条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当就法规案的有关问题进行调查研究，听取各方面意见。
会议议程入口核对
-/
def check_90be3d8a3bbb_46 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "法制委员会、有关的专门委员会和常务委员会工作机构应当就法规案的有关问题进行调查研究，听取各方面意见"⟩
theorem rule_90be3d8a3bbb_46 (e : Evidence) :
    review check_90be3d8a3bbb_46 e = .entryMet ↔ entryConditions check_90be3d8a3bbb_46 e :=
  entry_iff check_90be3d8a3bbb_46 e
example : tests check_90be3d8a3bbb_46 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
