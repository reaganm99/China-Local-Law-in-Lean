import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，由主席团交有关委员会进行审议，提出审议意见，并印发会议。
会议议程入口核对
-/
def check_79d7e9ae22cb_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由主席团交有关委员会进行审议，提出审议意见，并印发会议"⟩
theorem rule_79d7e9ae22cb_26 (e : Evidence) :
    review check_79d7e9ae22cb_26 e = .entryMet ↔ entryConditions check_79d7e9ae22cb_26 e :=
  entry_iff check_79d7e9ae22cb_26 e
example : tests check_79d7e9ae22cb_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_79d7e9ae22cb_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_79d7e9ae22cb_27 (e : Evidence) :
    review check_79d7e9ae22cb_27 e = .entryMet ↔ entryConditions check_79d7e9ae22cb_27 e :=
  entry_iff check_79d7e9ae22cb_27 e
example : tests check_79d7e9ae22cb_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_79d7e9ae22cb_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_79d7e9ae22cb_29 (e : Evidence) :
    review check_79d7e9ae22cb_29 e = .entryMet ↔ entryConditions check_79d7e9ae22cb_29 e :=
  entry_iff check_79d7e9ae22cb_29 e
example : tests check_79d7e9ae22cb_29 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十九条（节选）　列入市人大常委会会议议程的地方性法规案，一般应当经两次市人大常委会会议审议后再交付表决。
会议议程入口核对
-/
def check_79d7e9ae22cb_39 : Rule :=
  ⟨"市人大常委会会议", .standing, .localRegulation, false, "一般应当经两次市人大常委会会议审议后再交付表决"⟩
theorem rule_79d7e9ae22cb_39 (e : Evidence) :
    review check_79d7e9ae22cb_39 e = .entryMet ↔ entryConditions check_79d7e9ae22cb_39 e :=
  entry_iff check_79d7e9ae22cb_39 e
example : tests check_79d7e9ae22cb_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第五十三条（节选）　列入市人大常委会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向市人大常委会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_79d7e9ae22cb_53 : Rule :=
  ⟨"市人大常委会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向市人大常委会报告，对该法规案的审议即行终止"⟩
theorem rule_79d7e9ae22cb_53 (e : Evidence) :
    review check_79d7e9ae22cb_53 e = .entryMet ↔ entryConditions check_79d7e9ae22cb_53 e :=
  entry_iff check_79d7e9ae22cb_53 e
example : tests check_79d7e9ae22cb_53 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
