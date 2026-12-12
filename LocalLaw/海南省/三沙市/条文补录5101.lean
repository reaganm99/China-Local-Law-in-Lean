import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十八条（节选）　列入市人大常委会会议议程的地方性法规案，一般应当经两次市人大常委会会议审议后再交付表决。
会议议程入口核对
-/
def check_31c058ae6067_38 : Rule :=
  ⟨"市人大常委会会议", .standing, .localRegulation, false, "一般应当经两次市人大常委会会议审议后再交付表决"⟩
theorem rule_31c058ae6067_38 (e : Evidence) :
    review check_31c058ae6067_38 e = .entryMet ↔ entryConditions check_31c058ae6067_38 e :=
  entry_iff check_31c058ae6067_38 e
example : tests check_31c058ae6067_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十五条（节选）　列入市人大常委会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向市人大常委会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_31c058ae6067_45 : Rule :=
  ⟨"市人大常委会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向市人大常委会报告，对该法规案的审议即行终止"⟩
theorem rule_31c058ae6067_45 (e : Evidence) :
    review check_31c058ae6067_45 e = .entryMet ↔ entryConditions check_31c058ae6067_45 e :=
  entry_iff check_31c058ae6067_45 e
example : tests check_31c058ae6067_45 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
