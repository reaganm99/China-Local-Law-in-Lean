import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_f3155e3327e6_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_f3155e3327e6_24 (e : Evidence) :
    review check_f3155e3327e6_24 e = .entryMet ↔ entryConditions check_f3155e3327e6_24 e :=
  entry_iff check_f3155e3327e6_24 e
example : tests check_f3155e3327e6_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明。
会议议程入口核对
-/
def check_f3155e3327e6_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明"⟩
theorem rule_f3155e3327e6_25 (e : Evidence) :
    review check_f3155e3327e6_25 e = .entryMet ↔ entryConditions check_f3155e3327e6_25 e :=
  entry_iff check_f3155e3327e6_25 e
example : tests check_f3155e3327e6_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_f3155e3327e6_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_f3155e3327e6_28 (e : Evidence) :
    review check_f3155e3327e6_28 e = .entryMet ↔ entryConditions check_f3155e3327e6_28 e :=
  entry_iff check_f3155e3327e6_28 e
example : tests check_f3155e3327e6_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决；
会议议程入口核对
-/
def check_f3155e3327e6_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_f3155e3327e6_35 (e : Evidence) :
    review check_f3155e3327e6_35 e = .entryMet ↔ entryConditions check_f3155e3327e6_35 e :=
  entry_iff check_f3155e3327e6_35 e
example : tests check_f3155e3327e6_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，法制工作委员会应当收集整理各方面的意见以及其他有关资料，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议。
会议议程入口核对
-/
def check_f3155e3327e6_47 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "法制工作委员会应当收集整理各方面的意见以及其他有关资料，分送法制委员会和有关专门委员会、常务委员会有关工作机构，并根据需要印发会议"⟩
theorem rule_f3155e3327e6_47 (e : Evidence) :
    review check_f3155e3327e6_47 e = .entryMet ↔ entryConditions check_f3155e3327e6_47 e :=
  entry_iff check_f3155e3327e6_47 e
example : tests check_f3155e3327e6_47 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十八条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议。
议程及表决前阶段核对
-/
def check_f3155e3327e6_48 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，终止该法规案的审议"⟩
theorem rule_f3155e3327e6_48 (e : Evidence) :
    review check_f3155e3327e6_48 e = .entryMet ↔ entryConditions check_f3155e3327e6_48 e :=
  entry_iff check_f3155e3327e6_48 e
example : tests check_f3155e3327e6_48 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_f3155e3327e6_50 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对制定该法规的必要性、可行性等重大问题意见分歧较大，搁置审议满两年，或者因暂不交付表决经过两年没有再列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_f3155e3327e6_50 (e : Evidence) :
    review check_f3155e3327e6_50 e = .entryMet ↔ entryConditions check_f3155e3327e6_50 e :=
  entry_iff check_f3155e3327e6_50 e
example : tests check_f3155e3327e6_50 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
