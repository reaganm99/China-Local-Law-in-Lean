import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_5da7cfe53458_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_5da7cfe53458_28 (e : Evidence) :
    review check_5da7cfe53458_28 e = .entryMet ↔ entryConditions check_5da7cfe53458_28 e :=
  entry_iff check_5da7cfe53458_28 e
example : tests check_5da7cfe53458_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团的审议意见、有关专门委员会的审议意见和其他方面的意见对法规案进行统一审议，向主席团提出审议结果的报告和草案修改稿，对重要的不同意见，应当在审议结果的报告中予以说明。
会议议程入口核对
-/
def check_5da7cfe53458_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团的审议意见、有关专门委员会的审议意见和其他方面的意见对法规案进行统一审议，向主席团提出审议结果的报告和草案修改稿，对重要的不同意见，应当在审议结果的报告中予以说明"⟩
theorem rule_5da7cfe53458_29 (e : Evidence) :
    review check_5da7cfe53458_29 e = .entryMet ↔ entryConditions check_5da7cfe53458_29 e :=
  entry_iff check_5da7cfe53458_29 e
example : tests check_5da7cfe53458_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_5da7cfe53458_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_5da7cfe53458_32 (e : Evidence) :
    review check_5da7cfe53458_32 e = .entryMet ↔ entryConditions check_5da7cfe53458_32 e :=
  entry_iff check_5da7cfe53458_32 e
example : tests check_5da7cfe53458_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决；
会议议程入口核对
-/
def check_5da7cfe53458_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_5da7cfe53458_40 (e : Evidence) :
    review check_5da7cfe53458_40 e = .entryMet ↔ entryConditions check_5da7cfe53458_40 e :=
  entry_iff check_5da7cfe53458_40 e
example : tests check_5da7cfe53458_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五十二条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议。
议程及表决前阶段核对
-/
def check_5da7cfe53458_52 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议"⟩
theorem rule_5da7cfe53458_52 (e : Evidence) :
    review check_5da7cfe53458_52 e = .entryMet ↔ entryConditions check_5da7cfe53458_52 e :=
  entry_iff check_5da7cfe53458_52 e
example : tests check_5da7cfe53458_52 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五十四条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_5da7cfe53458_54 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_5da7cfe53458_54 (e : Evidence) :
    review check_5da7cfe53458_54 e = .entryMet ↔ entryConditions check_5da7cfe53458_54 e :=
  entry_iff check_5da7cfe53458_54 e
example : tests check_5da7cfe53458_54 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
