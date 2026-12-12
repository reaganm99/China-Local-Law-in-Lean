import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_0ce8f41ab7e1_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0ce8f41ab7e1_28 (e : Evidence) :
    review check_0ce8f41ab7e1_28 e = .entryMet ↔ entryConditions check_0ce8f41ab7e1_28 e :=
  entry_iff check_0ce8f41ab7e1_28 e
example : tests check_0ce8f41ab7e1_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者部分修改，各方面意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_0ce8f41ab7e1_41 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者部分修改，各方面意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_0ce8f41ab7e1_41 (e : Evidence) :
    review check_0ce8f41ab7e1_41 e = .entryMet ↔ entryConditions check_0ce8f41ab7e1_41 e :=
  entry_iff check_0ce8f41ab7e1_41 e
example : tests check_0ce8f41ab7e1_41 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第四十八条（节选）　列入常务委员会会议议程的地方性法规案，法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_0ce8f41ab7e1_48 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_0ce8f41ab7e1_48 (e : Evidence) :
    review check_0ce8f41ab7e1_48 e = .entryMet ↔ entryConditions check_0ce8f41ab7e1_48 e :=
  entry_iff check_0ce8f41ab7e1_48 e
example : tests check_0ce8f41ab7e1_48 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
