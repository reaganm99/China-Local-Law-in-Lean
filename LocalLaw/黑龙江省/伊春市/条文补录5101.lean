import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_b49fe23c210b_36 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_b49fe23c210b_36 (e : Evidence) :
    review check_b49fe23c210b_36 e = .entryMet ↔ entryConditions check_b49fe23c210b_36 e :=
  entry_iff check_b49fe23c210b_36 e
example : tests check_b49fe23c210b_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十八条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_b49fe23c210b_38 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_b49fe23c210b_38 (e : Evidence) :
    review check_b49fe23c210b_38 e = .entryMet ↔ entryConditions check_b49fe23c210b_38 e :=
  entry_iff check_b49fe23c210b_38 e
example : tests check_b49fe23c210b_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第四十六条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者只作部分修改，各方面意见比较一致的，或者遇有紧急情形的，经常务委员会主任会议决定，可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_b49fe23c210b_46 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "调整事项较为单一或者只作部分修改，各方面意见比较一致的，或者遇有紧急情形的，经常务委员会主任会议决定，可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_b49fe23c210b_46 (e : Evidence) :
    review check_b49fe23c210b_46 e = .entryMet ↔ entryConditions check_b49fe23c210b_46 e :=
  entry_iff check_b49fe23c210b_46 e
example : tests check_b49fe23c210b_46 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第五十三条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当收集整理分组审议意见和各方面提出的意见以及其他有关资料，分送法制委员会、有关的专门委员会和工作委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_b49fe23c210b_53 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作机构应当收集整理分组审议意见和各方面提出的意见以及其他有关资料，分送法制委员会、有关的专门委员会和工作委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_b49fe23c210b_53 (e : Evidence) :
    review check_b49fe23c210b_53 e = .entryMet ↔ entryConditions check_b49fe23c210b_53 e :=
  entry_iff check_b49fe23c210b_53 e
example : tests check_b49fe23c210b_53 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
