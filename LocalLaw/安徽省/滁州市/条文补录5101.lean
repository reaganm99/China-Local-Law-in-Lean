import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第十六条（节选）　列入常务委员会会议议程的法规案，一般应当在会议举行的七日前将法规草案发给常务委员会组成人员。
会议议程入口核对
-/
def check_9138bc4f11fe_16 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当在会议举行的七日前将法规草案发给常务委员会组成人员"⟩
theorem rule_9138bc4f11fe_16 (e : Evidence) :
    review check_9138bc4f11fe_16 e = .entryMet ↔ entryConditions check_9138bc4f11fe_16 e :=
  entry_iff check_9138bc4f11fe_16 e
example : tests check_9138bc4f11fe_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第二十一条（节选）　列入常务委员会会议议程的法规案，常务委员会有关工作委员会应当广泛听取各方面的意见。
会议议程入口核对
-/
def check_9138bc4f11fe_21 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会有关工作委员会应当广泛听取各方面的意见"⟩
theorem rule_9138bc4f11fe_21 (e : Evidence) :
    review check_9138bc4f11fe_21 e = .entryMet ↔ entryConditions check_9138bc4f11fe_21 e :=
  entry_iff check_9138bc4f11fe_21 e
example : tests check_9138bc4f11fe_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
