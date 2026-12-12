import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决；
会议议程入口核对
-/
def check_88a1a68cbcbc_36 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_88a1a68cbcbc_36 (e : Evidence) :
    review check_88a1a68cbcbc_36 e = .entryMet ↔ entryConditions check_88a1a68cbcbc_36 e :=
  entry_iff check_88a1a68cbcbc_36 e
example : tests check_88a1a68cbcbc_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，常务委员会相关工作机构应当收集整理分组审议的意见，分送常务委员会组成人员、法制委员会、有关专门委员会和常务委员会有关工作机构。
会议议程入口核对
-/
def check_88a1a68cbcbc_47 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会相关工作机构应当收集整理分组审议的意见，分送常务委员会组成人员、法制委员会、有关专门委员会和常务委员会有关工作机构"⟩
theorem rule_88a1a68cbcbc_47 (e : Evidence) :
    review check_88a1a68cbcbc_47 e = .entryMet ↔ entryConditions check_88a1a68cbcbc_47 e :=
  entry_iff check_88a1a68cbcbc_47 e
example : tests check_88a1a68cbcbc_47 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十九条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_88a1a68cbcbc_49 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_88a1a68cbcbc_49 (e : Evidence) :
    review check_88a1a68cbcbc_49 e = .entryMet ↔ entryConditions check_88a1a68cbcbc_49 e :=
  entry_iff check_88a1a68cbcbc_49 e
example : tests check_88a1a68cbcbc_49 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
