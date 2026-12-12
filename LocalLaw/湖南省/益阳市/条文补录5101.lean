import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_239aa8b2b51d_11 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_239aa8b2b51d_11 (e : Evidence) :
    review check_239aa8b2b51d_11 e = .entryMet ↔ entryConditions check_239aa8b2b51d_11 e :=
  entry_iff check_239aa8b2b51d_11 e
example : tests check_239aa8b2b51d_11 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十二条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规草案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_239aa8b2b51d_12 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规草案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_239aa8b2b51d_12 (e : Evidence) :
    review check_239aa8b2b51d_12 e = .entryMet ↔ entryConditions check_239aa8b2b51d_12 e :=
  entry_iff check_239aa8b2b51d_12 e
example : tests check_239aa8b2b51d_12 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第十四条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_239aa8b2b51d_14 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_239aa8b2b51d_14 (e : Evidence) :
    review check_239aa8b2b51d_14 e = .entryMet ↔ entryConditions check_239aa8b2b51d_14 e :=
  entry_iff check_239aa8b2b51d_14 e
example : tests check_239aa8b2b51d_14 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第二十一条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，一般应当经过三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_239aa8b2b51d_21 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, false, "一般应当经过三次常务委员会会议审议后再交付表决"⟩
theorem rule_239aa8b2b51d_21 (e : Evidence) :
    review check_239aa8b2b51d_21 e = .entryMet ↔ entryConditions check_239aa8b2b51d_21 e :=
  entry_iff check_239aa8b2b51d_21 e
example : tests check_239aa8b2b51d_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三十条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当收集整理分组审议意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，经主任会议决定，印发常务委员会会议。
会议议程入口核对
-/
def check_239aa8b2b51d_30 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作委员会应当收集整理分组审议意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，经主任会议决定，印发常务委员会会议"⟩
theorem rule_239aa8b2b51d_30 (e : Evidence) :
    review check_239aa8b2b51d_30 e = .entryMet ↔ entryConditions check_239aa8b2b51d_30 e :=
  entry_iff check_239aa8b2b51d_30 e
example : tests check_239aa8b2b51d_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第三十三条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_239aa8b2b51d_33 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_239aa8b2b51d_33 (e : Evidence) :
    review check_239aa8b2b51d_33 e = .entryMet ↔ entryConditions check_239aa8b2b51d_33 e :=
  entry_iff check_239aa8b2b51d_33 e
example : tests check_239aa8b2b51d_33 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
