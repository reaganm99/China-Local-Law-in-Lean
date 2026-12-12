import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，主席团可以交有关专门委员会审议，提出审议意见，并印发会议。
会议议程入口核对
-/
def check_9b09218cc756_18 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "主席团可以交有关专门委员会审议，提出审议意见，并印发会议"⟩
theorem rule_9b09218cc756_18 (e : Evidence) :
    review check_9b09218cc756_18 e = .entryMet ↔ entryConditions check_9b09218cc756_18 e :=
  entry_iff check_9b09218cc756_18 e
example : tests check_9b09218cc756_18 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_9b09218cc756_30 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_9b09218cc756_30 (e : Evidence) :
    review check_9b09218cc756_30 e = .entryMet ↔ entryConditions check_9b09218cc756_30 e :=
  entry_iff check_9b09218cc756_30 e
example : tests check_9b09218cc756_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十九条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_9b09218cc756_39 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_9b09218cc756_39 (e : Evidence) :
    review check_9b09218cc756_39 e = .entryMet ↔ entryConditions check_9b09218cc756_39 e :=
  entry_iff check_9b09218cc756_39 e
example : tests check_9b09218cc756_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
