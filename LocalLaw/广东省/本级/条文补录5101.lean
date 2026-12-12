import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十七条（节选）　列入常务委员会会议议程的议案，由主任会议根据审议情况，决定是否提交表决。
会议议程入口核对
-/
def check_b244498400a5_27 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由主任会议根据审议情况，决定是否提交表决"⟩
theorem rule_b244498400a5_27 (e : Evidence) :
    review check_b244498400a5_27 e = .entryMet ↔ entryConditions check_b244498400a5_27 e :=
  entry_iff check_b244498400a5_27 e
example : tests check_b244498400a5_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三十二条（节选）　列入省人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_a9ef6a47ad76_32 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_a9ef6a47ad76_32 (e : Evidence) :
    review check_a9ef6a47ad76_32 e = .entryMet ↔ entryConditions check_a9ef6a47ad76_32 e :=
  entry_iff check_a9ef6a47ad76_32 e
example : tests check_a9ef6a47ad76_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三十三条（节选）　列入省人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_a9ef6a47ad76_33 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_a9ef6a47ad76_33 (e : Evidence) :
    review check_a9ef6a47ad76_33 e = .entryMet ↔ entryConditions check_a9ef6a47ad76_33 e :=
  entry_iff check_a9ef6a47ad76_33 e
example : tests check_a9ef6a47ad76_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十一条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_a9ef6a47ad76_61 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_a9ef6a47ad76_61 (e : Evidence) :
    review check_a9ef6a47ad76_61 e = .entryMet ↔ entryConditions check_a9ef6a47ad76_61 e :=
  entry_iff check_a9ef6a47ad76_61 e
example : tests check_a9ef6a47ad76_61 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
