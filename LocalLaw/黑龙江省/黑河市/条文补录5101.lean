import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_d1e809aaf680_35 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_d1e809aaf680_35 (e : Evidence) :
    review check_d1e809aaf680_35 e = .entryMet ↔ entryConditions check_d1e809aaf680_35 e :=
  entry_iff check_d1e809aaf680_35 e
example : tests check_d1e809aaf680_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十五条（节选）　列入常务委员会会议议程的法规案，存在较大意见分歧的，经主任会议决定，可以经过三次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_d1e809aaf680_45 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "存在较大意见分歧的，经主任会议决定，可以经过三次常务委员会会议审议后交付表决"⟩
theorem rule_d1e809aaf680_45 (e : Evidence) :
    review check_d1e809aaf680_45 e = .entryMet ↔ entryConditions check_d1e809aaf680_45 e :=
  entry_iff check_d1e809aaf680_45 e
example : tests check_d1e809aaf680_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
