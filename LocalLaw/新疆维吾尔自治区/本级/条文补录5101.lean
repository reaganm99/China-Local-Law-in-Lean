import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十五条（节选）　列入自治区人民代表大会会议议程的法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_a43a4efdddf9_25 : Rule :=
  ⟨"自治区人民代表大会会议", .congress, .regulation, false, "大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_a43a4efdddf9_25 (e : Evidence) :
    review check_a43a4efdddf9_25 e = .entryMet ↔ entryConditions check_a43a4efdddf9_25 e :=
  entry_iff check_a43a4efdddf9_25 e
example : tests check_a43a4efdddf9_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十六条（节选）　列入自治区人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_a43a4efdddf9_26 : Rule :=
  ⟨"自治区人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_a43a4efdddf9_26 (e : Evidence) :
    review check_a43a4efdddf9_26 e = .entryMet ↔ entryConditions check_a43a4efdddf9_26 e :=
  entry_iff check_a43a4efdddf9_26 e
example : tests check_a43a4efdddf9_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，一般应当经过两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_a43a4efdddf9_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_a43a4efdddf9_34 (e : Evidence) :
    review check_a43a4efdddf9_34 e = .entryMet ↔ entryConditions check_a43a4efdddf9_34 e :=
  entry_iff check_a43a4efdddf9_34 e
example : tests check_a43a4efdddf9_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会或者常务委员会有关工作机构应当听取各方面的意见，并将法规草案发送有关机关、组织征求意见。
会议议程入口核对
-/
def check_a43a4efdddf9_41 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "法制委员会、有关的专门委员会或者常务委员会有关工作机构应当听取各方面的意见，并将法规草案发送有关机关、组织征求意见"⟩
theorem rule_a43a4efdddf9_41 (e : Evidence) :
    review check_a43a4efdddf9_41 e = .entryMet ↔ entryConditions check_a43a4efdddf9_41 e :=
  entry_iff check_a43a4efdddf9_41 e
example : tests check_a43a4efdddf9_41 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十五条（节选）　列入会议议程的议案，由各代表团进行审议，由主席团决定提请自治区人民代表大会全体会议表决；
会议议程入口核对
-/
def check_f8fbae7d799a_25 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团进行审议，由主席团决定提请自治区人民代表大会全体会议表决"⟩
theorem rule_f8fbae7d799a_25 (e : Evidence) :
    review check_f8fbae7d799a_25 e = .entryMet ↔ entryConditions check_f8fbae7d799a_25 e :=
  entry_iff check_f8fbae7d799a_25 e
example : tests check_f8fbae7d799a_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十六条（节选）　列入会议议程的地方性法规案，自治区人民代表大会全体会议听取该法规案的说明后，交各代表团审议，并由法制委员会、有关专门委员会审议。
会议议程入口核对
-/
def check_f8fbae7d799a_26 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "自治区人民代表大会全体会议听取该法规案的说明后，交各代表团审议，并由法制委员会、有关专门委员会审议"⟩
theorem rule_f8fbae7d799a_26 (e : Evidence) :
    review check_f8fbae7d799a_26 e = .entryMet ↔ entryConditions check_f8fbae7d799a_26 e :=
  entry_iff check_f8fbae7d799a_26 e
example : tests check_f8fbae7d799a_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十一条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由自治区人民代表大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，报自治区人民代表大会下次会议备案，或者交由自治区人民代表大会常务委员会提出报告，提请自治区人民代表大会下次会议审议。
会议议程入口核对
-/
def check_f8fbae7d799a_31 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由自治区人民代表大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，报自治区人民代表大会下次会议备案，或者交由自治区人民代表大会常务委员会提出报告，提请自治区人民代表大会下次会议审议"⟩
theorem rule_f8fbae7d799a_31 (e : Evidence) :
    review check_f8fbae7d799a_31 e = .entryMet ↔ entryConditions check_f8fbae7d799a_31 e :=
  entry_iff check_f8fbae7d799a_31 e
example : tests check_f8fbae7d799a_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
