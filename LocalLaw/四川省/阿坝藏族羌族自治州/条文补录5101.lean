import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第二十六条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经大会主席团同意，并向大会报告，对该项法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_73c48b1aaf1b_26 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经大会主席团同意，并向大会报告，对该项法规案的审议即行终止"⟩
theorem rule_73c48b1aaf1b_26 (e : Evidence) :
    review check_73c48b1aaf1b_26 e = .entryMet ↔ entryConditions check_73c48b1aaf1b_26 e :=
  entry_iff check_73c48b1aaf1b_26 e
example : tests check_73c48b1aaf1b_26 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当收集整理会议审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_73c48b1aaf1b_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作机构应当收集整理会议审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_73c48b1aaf1b_40 (e : Evidence) :
    review check_73c48b1aaf1b_40 e = .entryMet ↔ entryConditions check_73c48b1aaf1b_40 e :=
  entry_iff check_73c48b1aaf1b_40 e
example : tests check_73c48b1aaf1b_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_73c48b1aaf1b_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，该地方性法规案的审议即行终止"⟩
theorem rule_73c48b1aaf1b_42 (e : Evidence) :
    review check_73c48b1aaf1b_42 e = .entryMet ↔ entryConditions check_73c48b1aaf1b_42 e :=
  entry_iff check_73c48b1aaf1b_42 e
example : tests check_73c48b1aaf1b_42 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
