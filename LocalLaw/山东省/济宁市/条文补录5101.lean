import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_0d01e7fd8e81_15 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0d01e7fd8e81_15 (e : Evidence) :
    review check_0d01e7fd8e81_15 e = .entryMet ↔ entryConditions check_0d01e7fd8e81_15 e :=
  entry_iff check_0d01e7fd8e81_15 e
example : tests check_0d01e7fd8e81_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会（以下称法制委员会）根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_0d01e7fd8e81_16 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会（以下称法制委员会）根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_0d01e7fd8e81_16 (e : Evidence) :
    review check_0d01e7fd8e81_16 e = .entryMet ↔ entryConditions check_0d01e7fd8e81_16 e :=
  entry_iff check_0d01e7fd8e81_16 e
example : tests check_0d01e7fd8e81_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第三十五条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_0d01e7fd8e81_35 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_0d01e7fd8e81_35 (e : Evidence) :
    review check_0d01e7fd8e81_35 e = .entryMet ↔ entryConditions check_0d01e7fd8e81_35 e :=
  entry_iff check_0d01e7fd8e81_35 e
example : tests check_0d01e7fd8e81_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
