import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法案的审议即行终止。
议程及表决前阶段核对
-/
def check_c1a3abfdb4f8_21 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法案的审议即行终止"⟩
theorem rule_c1a3abfdb4f8_21 (e : Evidence) :
    review check_c1a3abfdb4f8_21 e = .entryMet ↔ entryConditions check_c1a3abfdb4f8_21 e :=
  entry_iff check_c1a3abfdb4f8_21 e
example : tests check_c1a3abfdb4f8_21 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_c1a3abfdb4f8_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_c1a3abfdb4f8_23 (e : Evidence) :
    review check_c1a3abfdb4f8_23 e = .entryMet ↔ entryConditions check_c1a3abfdb4f8_23 e :=
  entry_iff check_c1a3abfdb4f8_23 e
example : tests check_c1a3abfdb4f8_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，有关委员会应当将法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家听取意见。
会议议程入口核对
-/
def check_c1a3abfdb4f8_38 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "有关委员会应当将法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家听取意见"⟩
theorem rule_c1a3abfdb4f8_38 (e : Evidence) :
    review check_c1a3abfdb4f8_38 e = .entryMet ↔ entryConditions check_c1a3abfdb4f8_38 e :=
  entry_iff check_c1a3abfdb4f8_38 e
example : tests check_c1a3abfdb4f8_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
