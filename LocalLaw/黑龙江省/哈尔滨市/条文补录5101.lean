import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_bfd4409ecff7_34 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_bfd4409ecff7_34 (e : Evidence) :
    review check_bfd4409ecff7_34 e = .entryMet ↔ entryConditions check_bfd4409ecff7_34 e :=
  entry_iff check_bfd4409ecff7_34 e
example : tests check_bfd4409ecff7_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的地方性法规案，经各代表团和有关专门委员会审议后，由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_bfd4409ecff7_35 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "经各代表团和有关专门委员会审议后，由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_bfd4409ecff7_35 (e : Evidence) :
    review check_bfd4409ecff7_35 e = .entryMet ↔ entryConditions check_bfd4409ecff7_35 e :=
  entry_iff check_bfd4409ecff7_35 e
example : tests check_bfd4409ecff7_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十二条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决，由法制委员会根据常务委员会组成人员和各方面提出的意见进行审议、修改，提出审议结果报告和地方性法规草案表决稿。
会议议程入口核对
-/
def check_bfd4409ecff7_52 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决，由法制委员会根据常务委员会组成人员和各方面提出的意见进行审议、修改，提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_bfd4409ecff7_52 (e : Evidence) :
    review check_bfd4409ecff7_52 e = .entryMet ↔ entryConditions check_bfd4409ecff7_52 e :=
  entry_iff check_bfd4409ecff7_52 e
example : tests check_bfd4409ecff7_52 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
