import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第十四条（节选）　列入常务委员会会议议程的法规案，一般应当在会议举行的七日前将法规草案发给常务委员会组成人员。
会议议程入口核对
-/
def check_1f3ec6511c3a_14 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当在会议举行的七日前将法规草案发给常务委员会组成人员"⟩
theorem rule_1f3ec6511c3a_14 (e : Evidence) :
    review check_1f3ec6511c3a_14 e = .entryMet ↔ entryConditions check_1f3ec6511c3a_14 e :=
  entry_iff check_1f3ec6511c3a_14 e
example : tests check_1f3ec6511c3a_14 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第十九条（节选）　列入常务委员会会议议程的法规案，常务委员会有关工作委员会应当广泛听取各方面的意见。
会议议程入口核对
-/
def check_1f3ec6511c3a_19 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会有关工作委员会应当广泛听取各方面的意见"⟩
theorem rule_1f3ec6511c3a_19 (e : Evidence) :
    review check_1f3ec6511c3a_19 e = .entryMet ↔ entryConditions check_1f3ec6511c3a_19 e :=
  entry_iff check_1f3ec6511c3a_19 e
example : tests check_1f3ec6511c3a_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
