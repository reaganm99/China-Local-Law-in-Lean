import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十七条（节选）　列入自治州人民代表大会会议议程的法规案，在大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_de809fdb6188_17 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "在大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_de809fdb6188_17 (e : Evidence) :
    review check_de809fdb6188_17 e = .entryMet ↔ entryConditions check_de809fdb6188_17 e :=
  entry_iff check_de809fdb6188_17 e
example : tests check_de809fdb6188_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十八条（节选）　列入自治州人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_de809fdb6188_18 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_de809fdb6188_18 (e : Evidence) :
    review check_de809fdb6188_18 e = .entryMet ↔ entryConditions check_de809fdb6188_18 e :=
  entry_iff check_de809fdb6188_18 e
example : tests check_de809fdb6188_18 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会或者常务委员会有关工作机构应当听取各方面的意见，并将法规草案发送有关机关、组织征求意见。
会议议程入口核对
-/
def check_de809fdb6188_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "法制委员会、有关的专门委员会或者常务委员会有关工作机构应当听取各方面的意见，并将法规草案发送有关机关、组织征求意见"⟩
theorem rule_de809fdb6188_34 (e : Evidence) :
    review check_de809fdb6188_34 e = .entryMet ↔ entryConditions check_de809fdb6188_34 e :=
  entry_iff check_de809fdb6188_34 e
example : tests check_de809fdb6188_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十五条（节选）　列入会议议程的议案，由各代表团进行审议，由主席团决定提请自治州人民代表大会全体会议表决；
会议议程入口核对
-/
def check_e565cc57b887_25 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团进行审议，由主席团决定提请自治州人民代表大会全体会议表决"⟩
theorem rule_e565cc57b887_25 (e : Evidence) :
    review check_e565cc57b887_25 e = .entryMet ↔ entryConditions check_e565cc57b887_25 e :=
  entry_iff check_e565cc57b887_25 e
example : tests check_e565cc57b887_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十六条（节选）　列入会议议程的地方性法规案，自治州人民代表大会全体会议听取该法规案的说明后，交各代表团审议，并由法制委员会、有关专门委员会审议。
会议议程入口核对
-/
def check_e565cc57b887_26 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "自治州人民代表大会全体会议听取该法规案的说明后，交各代表团审议，并由法制委员会、有关专门委员会审议"⟩
theorem rule_e565cc57b887_26 (e : Evidence) :
    review check_e565cc57b887_26 e = .entryMet ↔ entryConditions check_e565cc57b887_26 e :=
  entry_iff check_e565cc57b887_26 e
example : tests check_e565cc57b887_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第三十条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由自治州人民代表大会全体会议决定，可以授权自治州人民代表大会常务委员会审议决定，报自治州人民代表大会下次会议备案，或者交由自治州人民代表大会常务委员会提出报告，提请自治州人民代表大会下次会议审议。
会议议程入口核对
-/
def check_e565cc57b887_30 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由自治州人民代表大会全体会议决定，可以授权自治州人民代表大会常务委员会审议决定，报自治州人民代表大会下次会议备案，或者交由自治州人民代表大会常务委员会提出报告，提请自治州人民代表大会下次会议审议"⟩
theorem rule_e565cc57b887_30 (e : Evidence) :
    review check_e565cc57b887_30 e = .entryMet ↔ entryConditions check_e565cc57b887_30 e :=
  entry_iff check_e565cc57b887_30 e
example : tests check_e565cc57b887_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
