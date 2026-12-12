import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议；
会议议程入口核对
-/
def check_ff11cf0aafc1_33 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_ff11cf0aafc1_33 (e : Evidence) :
    review check_ff11cf0aafc1_33 e = .entryMet ↔ entryConditions check_ff11cf0aafc1_33 e :=
  entry_iff check_ff11cf0aafc1_33 e
example : tests check_ff11cf0aafc1_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见或者常务委员会有关工作机构的研究意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_ff11cf0aafc1_34 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见或者常务委员会有关工作机构的研究意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，经主席团会议审议通过后，印发会议"⟩
theorem rule_ff11cf0aafc1_34 (e : Evidence) :
    review check_ff11cf0aafc1_34 e = .entryMet ↔ entryConditions check_ff11cf0aafc1_34 e :=
  entry_iff check_ff11cf0aafc1_34 e
example : tests check_ff11cf0aafc1_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第三十七条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，一般应当经三次常务委员会会议审议后，再交付常务委员会会议表决。
会议议程入口核对
-/
def check_ff11cf0aafc1_37 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, false, "一般应当经三次常务委员会会议审议后，再交付常务委员会会议表决"⟩
theorem rule_ff11cf0aafc1_37 (e : Evidence) :
    review check_ff11cf0aafc1_37 e = .entryMet ↔ entryConditions check_ff11cf0aafc1_37 e :=
  entry_iff check_ff11cf0aafc1_37 e
example : tests check_ff11cf0aafc1_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
