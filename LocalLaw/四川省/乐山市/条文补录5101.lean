import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_30daabc5cd8f_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_30daabc5cd8f_24 (e : Evidence) :
    review check_30daabc5cd8f_24 e = .entryMet ↔ entryConditions check_30daabc5cd8f_24 e :=
  entry_iff check_30daabc5cd8f_24 e
example : tests check_30daabc5cd8f_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者部分修改，各方面的意见比较一致的，也可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_30daabc5cd8f_36 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者部分修改，各方面的意见比较一致的，也可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_30daabc5cd8f_36 (e : Evidence) :
    review check_30daabc5cd8f_36 e = .entryMet ↔ entryConditions check_30daabc5cd8f_36 e :=
  entry_iff check_30daabc5cd8f_36 e
example : tests check_30daabc5cd8f_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理常务委员会组成人员的审议意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_30daabc5cd8f_44 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作机构应当收集整理常务委员会组成人员的审议意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_30daabc5cd8f_44 (e : Evidence) :
    review check_30daabc5cd8f_44 e = .entryMet ↔ entryConditions check_30daabc5cd8f_44 e :=
  entry_iff check_30daabc5cd8f_44 e
example : tests check_30daabc5cd8f_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
