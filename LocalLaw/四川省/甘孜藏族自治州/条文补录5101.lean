import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第二十一条（节选）　列入自治州人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_a74a7de74706_21 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_a74a7de74706_21 (e : Evidence) :
    review check_a74a7de74706_21 e = .entryMet ↔ entryConditions check_a74a7de74706_21 e :=
  entry_iff check_a74a7de74706_21 e
example : tests check_a74a7de74706_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者部分修改，各方面的意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_a74a7de74706_32 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "调整事项较为单一或者部分修改，各方面的意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_a74a7de74706_32 (e : Evidence) :
    review check_a74a7de74706_32 e = .entryMet ↔ entryConditions check_a74a7de74706_32 e :=
  entry_iff check_a74a7de74706_32 e
example : tests check_a74a7de74706_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面提出的意见，对法规案进行统一审议，提出修改情况报告或者审议结果报告和法规草案修改稿。
会议议程入口核对
-/
def check_a74a7de74706_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面提出的意见，对法规案进行统一审议，提出修改情况报告或者审议结果报告和法规草案修改稿"⟩
theorem rule_a74a7de74706_34 (e : Evidence) :
    review check_a74a7de74706_34 e = .entryMet ↔ entryConditions check_a74a7de74706_34 e :=
  entry_iff check_a74a7de74706_34 e
example : tests check_a74a7de74706_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
