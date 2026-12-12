import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿；
会议议程入口核对
-/
def check_84393de6381b_21 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿"⟩
theorem rule_84393de6381b_21 (e : Evidence) :
    review check_84393de6381b_21 e = .entryMet ↔ entryConditions check_84393de6381b_21 e :=
  entry_iff check_84393de6381b_21 e
example : tests check_84393de6381b_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后即交付表决，也可以在下次常务委员会会议上交付表决；
会议议程入口核对
-/
def check_84393de6381b_30 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后即交付表决，也可以在下次常务委员会会议上交付表决"⟩
theorem rule_84393de6381b_30 (e : Evidence) :
    review check_84393de6381b_30 e = .entryMet ↔ entryConditions check_84393de6381b_30 e :=
  entry_iff check_84393de6381b_30 e
example : tests check_84393de6381b_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当收集整理各方面提出的意见以及其他有关资料，印发常务委员会主任会议和法制委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_84393de6381b_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会有关工作机构应当收集整理各方面提出的意见以及其他有关资料，印发常务委员会主任会议和法制委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_84393de6381b_40 (e : Evidence) :
    review check_84393de6381b_40 e = .entryMet ↔ entryConditions check_84393de6381b_40 e :=
  entry_iff check_84393de6381b_40 e
example : tests check_84393de6381b_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
