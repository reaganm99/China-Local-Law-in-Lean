import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十五条（节选）　列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究或者有关方面有较大意见分歧的，经主任会议决定，可以暂不交付表决，交提案机关、提案人或者有关专门委员会、常务委员会有关工作机构研究，提出报告，再由主任会议决定提请以后的常务委员会会议审议或者终止审议。
会议议程入口核对
-/
def check_f49b044c4245_25 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "在审议中有重大问题需要进一步研究或者有关方面有较大意见分歧的，经主任会议决定，可以暂不交付表决，交提案机关、提案人或者有关专门委员会、常务委员会有关工作机构研究，提出报告，再由主任会议决定提请以后的常务委员会会议审议或者终止审议"⟩
theorem rule_f49b044c4245_25 (e : Evidence) :
    review check_f49b044c4245_25 e = .entryMet ↔ entryConditions check_f49b044c4245_25 e :=
  entry_iff check_f49b044c4245_25 e
example : tests check_f49b044c4245_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十六条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_f49b044c4245_26 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提案机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_f49b044c4245_26 (e : Evidence) :
    review check_f49b044c4245_26 e = .entryMet ↔ entryConditions check_f49b044c4245_26 e :=
  entry_iff check_f49b044c4245_26 e
example : tests check_f49b044c4245_26 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
