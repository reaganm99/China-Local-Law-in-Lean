import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，大会全体会议听取提案人的说明后，由各代表团进行审议，提案人应当派人听取意见，回答询问；
会议议程入口核对
-/
def check_e4ca6d605263_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "大会全体会议听取提案人的说明后，由各代表团进行审议，提案人应当派人听取意见，回答询问"⟩
theorem rule_e4ca6d605263_25 (e : Evidence) :
    review check_e4ca6d605263_25 e = .entryMet ↔ entryConditions check_e4ca6d605263_25 e :=
  entry_iff check_e4ca6d605263_25 e
example : tests check_e4ca6d605263_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_e4ca6d605263_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_e4ca6d605263_26 (e : Evidence) :
    review check_e4ca6d605263_26 e = .entryMet ↔ entryConditions check_e4ca6d605263_26 e :=
  entry_iff check_e4ca6d605263_26 e
example : tests check_e4ca6d605263_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_e4ca6d605263_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_e4ca6d605263_27 (e : Evidence) :
    review check_e4ca6d605263_27 e = .entryMet ↔ entryConditions check_e4ca6d605263_27 e :=
  entry_iff check_e4ca6d605263_27 e
example : tests check_e4ca6d605263_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当向主席团提交正当充分的书面撤回理由，经主席团会议研究后，报请大会决定。
议程及表决前阶段核对
-/
def check_e4ca6d605263_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当向主席团提交正当充分的书面撤回理由，经主席团会议研究后，报请大会决定"⟩
theorem rule_e4ca6d605263_28 (e : Evidence) :
    review check_e4ca6d605263_28 e = .entryMet ↔ entryConditions check_e4ca6d605263_28 e :=
  entry_iff check_e4ca6d605263_28 e
example : tests check_e4ca6d605263_28 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，一般应当经过三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_e4ca6d605263_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经过三次常务委员会会议审议后再交付表决"⟩
theorem rule_e4ca6d605263_35 (e : Evidence) :
    review check_e4ca6d605263_35 e = .entryMet ↔ entryConditions check_e4ca6d605263_35 e :=
  entry_iff check_e4ca6d605263_35 e
example : tests check_e4ca6d605263_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当收集整理分组审议的意见和社会各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_e4ca6d605263_44 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作机构应当收集整理分组审议的意见和社会各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_e4ca6d605263_44 (e : Evidence) :
    review check_e4ca6d605263_44 e = .entryMet ↔ entryConditions check_e4ca6d605263_44 e :=
  entry_iff check_e4ca6d605263_44 e
example : tests check_e4ca6d605263_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四十八条（节选）　列入常务委员会会议议程的法规案，各方面对制定该地方性法规的必要性、可行性等重大问题存在较大分歧而搁置审议满两年的，该法规案终止审议。
会议议程入口核对
-/
def check_e4ca6d605263_48 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "各方面对制定该地方性法规的必要性、可行性等重大问题存在较大分歧而搁置审议满两年的，该法规案终止审议"⟩
theorem rule_e4ca6d605263_48 (e : Evidence) :
    review check_e4ca6d605263_48 e = .entryMet ↔ entryConditions check_e4ca6d605263_48 e :=
  entry_iff check_e4ca6d605263_48 e
example : tests check_e4ca6d605263_48 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
