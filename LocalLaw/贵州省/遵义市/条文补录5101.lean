import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第二十条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规草案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_125278d274f5_20 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规草案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_125278d274f5_20 (e : Evidence) :
    review check_125278d274f5_20 e = .entryMet ↔ entryConditions check_125278d274f5_20 e :=
  entry_iff check_125278d274f5_20 e
example : tests check_125278d274f5_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十一条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_125278d274f5_31 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_125278d274f5_31 (e : Evidence) :
    review check_125278d274f5_31 e = .entryMet ↔ entryConditions check_125278d274f5_31 e :=
  entry_iff check_125278d274f5_31 e
example : tests check_125278d274f5_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一，各方面意见比较一致，或者遇有紧急情形的，由主任会议决定，可以经一次常务委员会会议审议后即交付表决；
会议议程入口核对
-/
def check_125278d274f5_32 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "调整事项较为单一，各方面意见比较一致，或者遇有紧急情形的，由主任会议决定，可以经一次常务委员会会议审议后即交付表决"⟩
theorem rule_125278d274f5_32 (e : Evidence) :
    review check_125278d274f5_32 e = .entryMet ↔ entryConditions check_125278d274f5_32 e :=
  entry_iff check_125278d274f5_32 e
example : tests check_125278d274f5_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
