import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第二十一条（节选）　列入自治州人民代表大会会议议程的法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_1d541eeecafa_21 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_1d541eeecafa_21 (e : Evidence) :
    review check_1d541eeecafa_21 e = .entryMet ↔ entryConditions check_1d541eeecafa_21 e :=
  entry_iff check_1d541eeecafa_21 e
example : tests check_1d541eeecafa_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第二十二条（节选）　列入自治州人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_1d541eeecafa_22 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_1d541eeecafa_22 (e : Evidence) :
    review check_1d541eeecafa_22 e = .entryMet ↔ entryConditions check_1d541eeecafa_22 e :=
  entry_iff check_1d541eeecafa_22 e
example : tests check_1d541eeecafa_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第二十四条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_1d541eeecafa_24 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_1d541eeecafa_24 (e : Evidence) :
    review check_1d541eeecafa_24 e = .entryMet ↔ entryConditions check_1d541eeecafa_24 e :=
  entry_iff check_1d541eeecafa_24 e
example : tests check_1d541eeecafa_24 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后即交付表决，也可以在下次常务委员会会议上交付表决。
会议议程入口核对
-/
def check_1d541eeecafa_30 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后即交付表决，也可以在下次常务委员会会议上交付表决"⟩
theorem rule_1d541eeecafa_30 (e : Evidence) :
    review check_1d541eeecafa_30 e = .entryMet ↔ entryConditions check_1d541eeecafa_30 e :=
  entry_iff check_1d541eeecafa_30 e
example : tests check_1d541eeecafa_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
