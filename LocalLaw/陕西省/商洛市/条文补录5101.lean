import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_00137d7bc0d4_18 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_00137d7bc0d4_18 (e : Evidence) :
    review check_00137d7bc0d4_18 e = .entryMet ↔ entryConditions check_00137d7bc0d4_18 e :=
  entry_iff check_00137d7bc0d4_18 e
example : tests check_00137d7bc0d4_18 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，常务委员会办公室应当收集整理分组审议的意见，印发常务委员会会议，同时分送法制委员会、有关的委员会和常务委员会法制工作委员会。
会议议程入口核对
-/
def check_00137d7bc0d4_33 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会办公室应当收集整理分组审议的意见，印发常务委员会会议，同时分送法制委员会、有关的委员会和常务委员会法制工作委员会"⟩
theorem rule_00137d7bc0d4_33 (e : Evidence) :
    review check_00137d7bc0d4_33 e = .entryMet ↔ entryConditions check_00137d7bc0d4_33 e :=
  entry_iff check_00137d7bc0d4_33 e
example : tests check_00137d7bc0d4_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
