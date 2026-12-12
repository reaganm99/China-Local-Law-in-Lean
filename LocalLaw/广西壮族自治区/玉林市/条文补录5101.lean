import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的法规案，由监察法制和司法委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿。
会议议程入口核对
-/
def check_ff8c0b74d175_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由监察法制和司法委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿"⟩
theorem rule_ff8c0b74d175_31 (e : Evidence) :
    review check_ff8c0b74d175_31 e = .entryMet ↔ entryConditions check_ff8c0b74d175_31 e :=
  entry_iff check_ff8c0b74d175_31 e
example : tests check_ff8c0b74d175_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_ff8c0b74d175_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经三次常务委员会会议审议后交付表决"⟩
theorem rule_ff8c0b74d175_40 (e : Evidence) :
    review check_ff8c0b74d175_40 e = .entryMet ↔ entryConditions check_ff8c0b74d175_40 e :=
  entry_iff check_ff8c0b74d175_40 e
example : tests check_ff8c0b74d175_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，由常务委员会法制工作机构负责收集整理常务委员会组成人员的审议意见和各方面提出的意见，分送监察法制和司法委员会和有关的专门委员会、起草人，并根据需要印发常务委员会会议。
会议议程入口核对
-/
def check_ff8c0b74d175_47 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由常务委员会法制工作机构负责收集整理常务委员会组成人员的审议意见和各方面提出的意见，分送监察法制和司法委员会和有关的专门委员会、起草人，并根据需要印发常务委员会会议"⟩
theorem rule_ff8c0b74d175_47 (e : Evidence) :
    review check_ff8c0b74d175_47 e = .entryMet ↔ entryConditions check_ff8c0b74d175_47 e :=
  entry_iff check_ff8c0b74d175_47 e
example : tests check_ff8c0b74d175_47 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五十三条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，向常务委员会报告，对该法规草案的审议即行终止。
议程及表决前阶段核对
-/
def check_ff8c0b74d175_53 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，向常务委员会报告，对该法规草案的审议即行终止"⟩
theorem rule_ff8c0b74d175_53 (e : Evidence) :
    review check_ff8c0b74d175_53 e = .entryMet ↔ entryConditions check_ff8c0b74d175_53 e :=
  entry_iff check_ff8c0b74d175_53 e
example : tests check_ff8c0b74d175_53 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
