import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_c6e29f0666d5_19 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_c6e29f0666d5_19 (e : Evidence) :
    review check_c6e29f0666d5_19 e = .entryMet ↔ entryConditions check_c6e29f0666d5_19 e :=
  entry_iff check_c6e29f0666d5_19 e
example : tests check_c6e29f0666d5_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二十条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_c6e29f0666d5_20 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_c6e29f0666d5_20 (e : Evidence) :
    review check_c6e29f0666d5_20 e = .entryMet ↔ entryConditions check_c6e29f0666d5_20 e :=
  entry_iff check_c6e29f0666d5_20 e
example : tests check_c6e29f0666d5_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的地方性法规案，经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿。
会议议程入口核对
-/
def check_c6e29f0666d5_21 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_c6e29f0666d5_21 (e : Evidence) :
    review check_c6e29f0666d5_21 e = .entryMet ↔ entryConditions check_c6e29f0666d5_21 e :=
  entry_iff check_c6e29f0666d5_21 e
example : tests check_c6e29f0666d5_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者只作部分修改，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_c6e29f0666d5_33 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者只作部分修改，各方面意见比较一致的，或者遇有紧急情形的，可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_c6e29f0666d5_33 (e : Evidence) :
    review check_c6e29f0666d5_33 e = .entryMet ↔ entryConditions check_c6e29f0666d5_33 e :=
  entry_iff check_c6e29f0666d5_33 e
example : tests check_c6e29f0666d5_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_c6e29f0666d5_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_c6e29f0666d5_40 (e : Evidence) :
    review check_c6e29f0666d5_40 e = .entryMet ↔ entryConditions check_c6e29f0666d5_40 e :=
  entry_iff check_c6e29f0666d5_40 e
example : tests check_c6e29f0666d5_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
