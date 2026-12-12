import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人关于地方性法规草案的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_64a97f9c26ef_17 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "大会全体会议听取提案人关于地方性法规草案的说明后，由各代表团进行审议"⟩
theorem rule_64a97f9c26ef_17 (e : Evidence) :
    review check_64a97f9c26ef_17 e = .entryMet ↔ entryConditions check_64a97f9c26ef_17 e :=
  entry_iff check_64a97f9c26ef_17 e
example : tests check_64a97f9c26ef_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_64a97f9c26ef_18 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_64a97f9c26ef_18 (e : Evidence) :
    review check_64a97f9c26ef_18 e = .entryMet ↔ entryConditions check_64a97f9c26ef_18 e :=
  entry_iff check_64a97f9c26ef_18 e
example : tests check_64a97f9c26ef_18 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第二十六条（节选）　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议初次审议三十日前，由市人大相关专门委员会征求省人大有关专门委员会的意见。
会议议程入口核对
-/
def check_64a97f9c26ef_26 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "应当在常务委员会会议初次审议三十日前，由市人大相关专门委员会征求省人大有关专门委员会的意见"⟩
theorem rule_64a97f9c26ef_26 (e : Evidence) :
    review check_64a97f9c26ef_26 e = .entryMet ↔ entryConditions check_64a97f9c26ef_26 e :=
  entry_iff check_64a97f9c26ef_26 e
example : tests check_64a97f9c26ef_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第二十九条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者部分修改的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决；
会议议程入口核对
-/
def check_64a97f9c26ef_29 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者部分修改的地方性法规案，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_64a97f9c26ef_29 (e : Evidence) :
    review check_64a97f9c26ef_29 e = .entryMet ↔ entryConditions check_64a97f9c26ef_29 e :=
  entry_iff check_64a97f9c26ef_29 e
example : tests check_64a97f9c26ef_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_64a97f9c26ef_34 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作委员会应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_64a97f9c26ef_34 (e : Evidence) :
    review check_64a97f9c26ef_34 e = .entryMet ↔ entryConditions check_64a97f9c26ef_34 e :=
  entry_iff check_64a97f9c26ef_34 e
example : tests check_64a97f9c26ef_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
