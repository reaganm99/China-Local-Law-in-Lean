import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十七条（节选）　列入常务委员会会议议程的议案，由主任会议根据审议情况，决定是否提交常务委员会会议表决。
会议议程入口核对
-/
def check_6c4c3da238b9_27 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由主任会议根据审议情况，决定是否提交常务委员会会议表决"⟩
theorem rule_6c4c3da238b9_27 (e : Evidence) :
    review check_6c4c3da238b9_27 e = .entryMet ↔ entryConditions check_6c4c3da238b9_27 e :=
  entry_iff check_6c4c3da238b9_27 e
example : tests check_6c4c3da238b9_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十七条（节选）　列入会议议程的议案，在交付大会全体会议表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
议程及表决前阶段核对
-/
def check_af71b7de1f3a_27 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止"⟩
theorem rule_af71b7de1f3a_27 (e : Evidence) :
    review check_af71b7de1f3a_27 e = .entryMet ↔ entryConditions check_af71b7de1f3a_27 e :=
  entry_iff check_af71b7de1f3a_27 e
example : tests check_af71b7de1f3a_27 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十八条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当收集整理各方面提出的重要意见，分送法制委员会和有关专门委员会，并根据需要，经主任会议决定，印发常务委员会会议。
会议议程入口核对
-/
def check_fc8a9b27dd84_28 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作委员会应当收集整理各方面提出的重要意见，分送法制委员会和有关专门委员会，并根据需要，经主任会议决定，印发常务委员会会议"⟩
theorem rule_fc8a9b27dd84_28 (e : Evidence) :
    review check_fc8a9b27dd84_28 e = .entryMet ↔ entryConditions check_fc8a9b27dd84_28 e :=
  entry_iff check_fc8a9b27dd84_28 e
example : tests check_fc8a9b27dd84_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_fc8a9b27dd84_30 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_fc8a9b27dd84_30 (e : Evidence) :
    review check_fc8a9b27dd84_30 e = .entryMet ↔ entryConditions check_fc8a9b27dd84_30 e :=
  entry_iff check_fc8a9b27dd84_30 e
example : tests check_fc8a9b27dd84_30 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
