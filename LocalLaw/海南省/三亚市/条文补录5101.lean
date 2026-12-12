import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，一般经两次会议审议才交付表决；
会议议程入口核对
-/
def check_f499fe853f4c_36 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般经两次会议审议才交付表决"⟩
theorem rule_f499fe853f4c_36 (e : Evidence) :
    review check_f499fe853f4c_36 e = .entryMet ↔ entryConditions check_f499fe853f4c_36 e :=
  entry_iff check_f499fe853f4c_36 e
example : tests check_f499fe853f4c_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第十九条（节选）　列入常务委员会会议议程的议案，常务委员会全体会议听取关于议案的说明。
会议议程入口核对
-/
def check_5c7e6830570b_19 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "常务委员会全体会议听取关于议案的说明"⟩
theorem rule_5c7e6830570b_19 (e : Evidence) :
    review check_5c7e6830570b_19 e = .entryMet ↔ entryConditions check_5c7e6830570b_19 e :=
  entry_iff check_5c7e6830570b_19 e
example : tests check_5c7e6830570b_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十三条（节选）　列入常务委员会会议议程的议案，在交付表决前，提出议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_5c7e6830570b_23 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提出议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_5c7e6830570b_23 (e : Evidence) :
    review check_5c7e6830570b_23 e = .entryMet ↔ entryConditions check_5c7e6830570b_23 e :=
  entry_iff check_5c7e6830570b_23 e
example : tests check_5c7e6830570b_23 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
