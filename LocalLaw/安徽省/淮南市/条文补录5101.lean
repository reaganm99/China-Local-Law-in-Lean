import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第十五条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿。
会议议程入口核对
-/
def check_d12bfe2853d5_15 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿"⟩
theorem rule_d12bfe2853d5_15 (e : Evidence) :
    review check_d12bfe2853d5_15 e = .entryMet ↔ entryConditions check_d12bfe2853d5_15 e :=
  entry_iff check_d12bfe2853d5_15 e
example : tests check_d12bfe2853d5_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第二十五条（节选）　列入常务委员会会议议程的法规案，一般应当在会议举行的七日前将法规草案发给常务委员会组成人员。
会议议程入口核对
-/
def check_d12bfe2853d5_25 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当在会议举行的七日前将法规草案发给常务委员会组成人员"⟩
theorem rule_d12bfe2853d5_25 (e : Evidence) :
    review check_d12bfe2853d5_25 e = .entryMet ↔ entryConditions check_d12bfe2853d5_25 e :=
  entry_iff check_d12bfe2853d5_25 e
example : tests check_d12bfe2853d5_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止，报省人民代表大会常务委员会备案。
议程及表决前阶段核对
-/
def check_d12bfe2853d5_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止，报省人民代表大会常务委员会备案"⟩
theorem rule_d12bfe2853d5_34 (e : Evidence) :
    review check_d12bfe2853d5_34 e = .entryMet ↔ entryConditions check_d12bfe2853d5_34 e :=
  entry_iff check_d12bfe2853d5_34 e
example : tests check_d12bfe2853d5_34 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
