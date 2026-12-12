import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十八条（节选）　列入会议议程的地方性法规案，市人民代表大会全体会议听取该法规案的说明后，交各代表团审议，并由法制委员会和有关专门委员会审议。
会议议程入口核对
-/
def check_e0cec71978f7_28 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "市人民代表大会全体会议听取该法规案的说明后，交各代表团审议，并由法制委员会和有关专门委员会审议"⟩
theorem rule_e0cec71978f7_28 (e : Evidence) :
    review check_e0cec71978f7_28 e = .entryMet ↔ entryConditions check_e0cec71978f7_28 e :=
  entry_iff check_e0cec71978f7_28 e
example : tests check_e0cec71978f7_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_6a70113aa015_22 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_6a70113aa015_22 (e : Evidence) :
    review check_6a70113aa015_22 e = .entryMet ↔ entryConditions check_6a70113aa015_22 e :=
  entry_iff check_6a70113aa015_22 e
example : tests check_6a70113aa015_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_6a70113aa015_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_6a70113aa015_23 (e : Evidence) :
    review check_6a70113aa015_23 e = .entryMet ↔ entryConditions check_6a70113aa015_23 e :=
  entry_iff check_6a70113aa015_23 e
example : tests check_6a70113aa015_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_6a70113aa015_33 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_6a70113aa015_33 (e : Evidence) :
    review check_6a70113aa015_33 e = .entryMet ↔ entryConditions check_6a70113aa015_33 e :=
  entry_iff check_6a70113aa015_33 e
example : tests check_6a70113aa015_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
