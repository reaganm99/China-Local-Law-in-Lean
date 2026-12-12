import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十五条（节选）　列入省人民代表大会会议议程的地方性法规案，由有关委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_97c3cc85b930_25 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由有关委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_97c3cc85b930_25 (e : Evidence) :
    review check_97c3cc85b930_25 e = .entryMet ↔ entryConditions check_97c3cc85b930_25 e :=
  entry_iff check_97c3cc85b930_25 e
example : tests check_97c3cc85b930_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十六条（节选）　列入省人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关委员会的审议意见对地方性法规草案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_97c3cc85b930_26 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关委员会的审议意见对地方性法规草案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_97c3cc85b930_26 (e : Evidence) :
    review check_97c3cc85b930_26 e = .entryMet ↔ entryConditions check_97c3cc85b930_26 e :=
  entry_iff check_97c3cc85b930_26 e
example : tests check_97c3cc85b930_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_97c3cc85b930_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_97c3cc85b930_42 (e : Evidence) :
    review check_97c3cc85b930_42 e = .entryMet ↔ entryConditions check_97c3cc85b930_42 e :=
  entry_iff check_97c3cc85b930_42 e
example : tests check_97c3cc85b930_42 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第四十五条（节选）　列入常务委员会会议议程的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_97c3cc85b930_45 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_97c3cc85b930_45 (e : Evidence) :
    review check_97c3cc85b930_45 e = .entryMet ↔ entryConditions check_97c3cc85b930_45 e :=
  entry_iff check_97c3cc85b930_45 e
example : tests check_97c3cc85b930_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十四条（节选）　列入会议议程的议案，大会全体会议听取该议案的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_b8a7c30951b7_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "大会全体会议听取该议案的说明后，由各代表团进行审议"⟩
theorem rule_b8a7c30951b7_34 (e : Evidence) :
    review check_b8a7c30951b7_34 e = .entryMet ↔ entryConditions check_b8a7c30951b7_34 e :=
  entry_iff check_b8a7c30951b7_34 e
example : tests check_b8a7c30951b7_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十五条（节选）　列入会议议程的地方性法规案，依照《云南省人民代表大会及其常务委员会立法条例》的规定进行审议和表决。
会议议程入口核对
-/
def check_b8a7c30951b7_35 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "依照《云南省人民代表大会及其常务委员会立法条例》的规定进行审议和表决"⟩
theorem rule_b8a7c30951b7_35 (e : Evidence) :
    review check_b8a7c30951b7_35 e = .entryMet ↔ entryConditions check_b8a7c30951b7_35 e :=
  entry_iff check_b8a7c30951b7_35 e
example : tests check_b8a7c30951b7_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十七条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_b8a7c30951b7_37 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_b8a7c30951b7_37 (e : Evidence) :
    review check_b8a7c30951b7_37 e = .entryMet ↔ entryConditions check_b8a7c30951b7_37 e :=
  entry_iff check_b8a7c30951b7_37 e
example : tests check_b8a7c30951b7_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
