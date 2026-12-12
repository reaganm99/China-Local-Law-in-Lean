import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第十六条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后交付表决，也可以经常务委员会会议第二次审议后交付下次常务委员会会议表决。
会议议程入口核对
-/
def check_443cceb2e3e1_16 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后交付表决，也可以经常务委员会会议第二次审议后交付下次常务委员会会议表决"⟩
theorem rule_443cceb2e3e1_16 (e : Evidence) :
    review check_443cceb2e3e1_16 e = .entryMet ↔ entryConditions check_443cceb2e3e1_16 e :=
  entry_iff check_443cceb2e3e1_16 e
example : tests check_443cceb2e3e1_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第二十三条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_443cceb2e3e1_23 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_443cceb2e3e1_23 (e : Evidence) :
    review check_443cceb2e3e1_23 e = .entryMet ↔ entryConditions check_443cceb2e3e1_23 e :=
  entry_iff check_443cceb2e3e1_23 e
example : tests check_443cceb2e3e1_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
