import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十八条（节选）　列入常务委员会会议议程的议案，由常务委员会主任会议提请常务委员会表决。
会议议程入口核对
-/
def check_53f650789672_38 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由常务委员会主任会议提请常务委员会表决"⟩
theorem rule_53f650789672_38 (e : Evidence) :
    review check_53f650789672_38 e = .entryMet ↔ entryConditions check_53f650789672_38 e :=
  entry_iff check_53f650789672_38 e
example : tests check_53f650789672_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会有关专门委员会进行审议，向市人民代表大会主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_44fe35306cd6_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会有关专门委员会进行审议，向市人民代表大会主席团提出审议意见，并印发会议"⟩
theorem rule_44fe35306cd6_26 (e : Evidence) :
    review check_44fe35306cd6_26 e = .entryMet ↔ entryConditions check_44fe35306cd6_26 e :=
  entry_iff check_44fe35306cd6_26 e
example : tests check_44fe35306cd6_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团和市人民代表大会有关专门委员会的审议意见，对地方性法规案进行统一审议，向市人民代表大会主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经市人民代表大会主席团会议审议通过后，印发市人民代表大会会议。
会议议程入口核对
-/
def check_44fe35306cd6_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团和市人民代表大会有关专门委员会的审议意见，对地方性法规案进行统一审议，向市人民代表大会主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经市人民代表大会主席团会议审议通过后，印发市人民代表大会会议"⟩
theorem rule_44fe35306cd6_27 (e : Evidence) :
    review check_44fe35306cd6_27 e = .entryMet ↔ entryConditions check_44fe35306cd6_27 e :=
  entry_iff check_44fe35306cd6_27 e
example : tests check_44fe35306cd6_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经市人民代表大会主席团同意，并向市人民代表大会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_44fe35306cd6_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经市人民代表大会主席团同意，并向市人民代表大会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_44fe35306cd6_29 (e : Evidence) :
    review check_44fe35306cd6_29 e = .entryMet ↔ entryConditions check_44fe35306cd6_29 e :=
  entry_iff check_44fe35306cd6_29 e
example : tests check_44fe35306cd6_29 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十五条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，一般应当经三次市人民代表大会常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_44fe35306cd6_35 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, false, "一般应当经三次市人民代表大会常务委员会会议审议后再交付表决"⟩
theorem rule_44fe35306cd6_35 (e : Evidence) :
    review check_44fe35306cd6_35 e = .entryMet ↔ entryConditions check_44fe35306cd6_35 e :=
  entry_iff check_44fe35306cd6_35 e
example : tests check_44fe35306cd6_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四十二条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，市人民代表大会有关专门委员会和市人民代表大会常务委员会工作机构应当就法规案的有关问题进行调查研究，开展立法协商，听取人民团体、社会组织、人大代表、政协委员、社会公众等各方面对立法工作的意见和建议。
会议议程入口核对
-/
def check_44fe35306cd6_42 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, false, "市人民代表大会有关专门委员会和市人民代表大会常务委员会工作机构应当就法规案的有关问题进行调查研究，开展立法协商，听取人民团体、社会组织、人大代表、政协委员、社会公众等各方面对立法工作的意见和建议"⟩
theorem rule_44fe35306cd6_42 (e : Evidence) :
    review check_44fe35306cd6_42 e = .entryMet ↔ entryConditions check_44fe35306cd6_42 e :=
  entry_iff check_44fe35306cd6_42 e
example : tests check_44fe35306cd6_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四十六条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经市人民代表大会常务委员会主任会议同意，并向市人民代表大会常务委员会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_44fe35306cd6_46 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经市人民代表大会常务委员会主任会议同意，并向市人民代表大会常务委员会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_44fe35306cd6_46 (e : Evidence) :
    review check_44fe35306cd6_46 e = .entryMet ↔ entryConditions check_44fe35306cd6_46 e :=
  entry_iff check_44fe35306cd6_46 e
example : tests check_44fe35306cd6_46 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
