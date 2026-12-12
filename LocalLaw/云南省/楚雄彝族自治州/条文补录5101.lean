import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第二十一条（节选）　列入自治州人民代表大会会议议程的法规案，由有关委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_8758a9f61eb9_21 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_8758a9f61eb9_21 (e : Evidence) :
    review check_8758a9f61eb9_21 e = .entryMet ↔ entryConditions check_8758a9f61eb9_21 e :=
  entry_iff check_8758a9f61eb9_21 e
example : tests check_8758a9f61eb9_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第二十五条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_8758a9f61eb9_25 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_8758a9f61eb9_25 (e : Evidence) :
    review check_8758a9f61eb9_25 e = .entryMet ↔ entryConditions check_8758a9f61eb9_25 e :=
  entry_iff check_8758a9f61eb9_25 e
example : tests check_8758a9f61eb9_25 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第三十八条（节选）　列入常务委员会会议议程的地方性法规案，由法制委员会、法制和监察司法工作委员会对其政治性、合法性、科学性、规范性以及针对性、适用性、可操作性等进行统一审议和研究。
会议议程入口核对
-/
def check_8758a9f61eb9_38 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "由法制委员会、法制和监察司法工作委员会对其政治性、合法性、科学性、规范性以及针对性、适用性、可操作性等进行统一审议和研究"⟩
theorem rule_8758a9f61eb9_38 (e : Evidence) :
    review check_8758a9f61eb9_38 e = .entryMet ↔ entryConditions check_8758a9f61eb9_38 e :=
  entry_iff check_8758a9f61eb9_38 e
example : tests check_8758a9f61eb9_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_8758a9f61eb9_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_8758a9f61eb9_40 (e : Evidence) :
    review check_8758a9f61eb9_40 e = .entryMet ↔ entryConditions check_8758a9f61eb9_40 e :=
  entry_iff check_8758a9f61eb9_40 e
example : tests check_8758a9f61eb9_40 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第四十三条（节选）　列入常务委员会会议议程的地方性法规案，自主任会议决定暂不付表决或者搁置审议之日起，经过两年没有再次列入常务委员会会议议程的，由法制委员会向主任会议提出，由主任会议决定并向常务委员会会议报告，该地方性法规案终止审议。
会议议程入口核对
-/
def check_8758a9f61eb9_43 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "自主任会议决定暂不付表决或者搁置审议之日起，经过两年没有再次列入常务委员会会议议程的，由法制委员会向主任会议提出，由主任会议决定并向常务委员会会议报告，该地方性法规案终止审议"⟩
theorem rule_8758a9f61eb9_43 (e : Evidence) :
    review check_8758a9f61eb9_43 e = .entryMet ↔ entryConditions check_8758a9f61eb9_43 e :=
  entry_iff check_8758a9f61eb9_43 e
example : tests check_8758a9f61eb9_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
