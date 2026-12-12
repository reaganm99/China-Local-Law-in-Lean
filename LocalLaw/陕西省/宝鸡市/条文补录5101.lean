import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_b74a5cc24ea3_16 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_b74a5cc24ea3_16 (e : Evidence) :
    review check_b74a5cc24ea3_16 e = .entryMet ↔ entryConditions check_b74a5cc24ea3_16 e :=
  entry_iff check_b74a5cc24ea3_16 e
example : tests check_b74a5cc24ea3_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第十七条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对涉及的合法性问题以及重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_b74a5cc24ea3_17 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对涉及的合法性问题以及重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_b74a5cc24ea3_17 (e : Evidence) :
    review check_b74a5cc24ea3_17 e = .entryMet ↔ entryConditions check_b74a5cc24ea3_17 e :=
  entry_iff check_b74a5cc24ea3_17 e
example : tests check_b74a5cc24ea3_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，常务委员会办事机构应当收集整理分组审议的意见、编印简报，印发常务委员会会议，同时分送法制委员会、有关的委员会和常务委员会法制工作委员会。
会议议程入口核对
-/
def check_b74a5cc24ea3_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会办事机构应当收集整理分组审议的意见、编印简报，印发常务委员会会议，同时分送法制委员会、有关的委员会和常务委员会法制工作委员会"⟩
theorem rule_b74a5cc24ea3_34 (e : Evidence) :
    review check_b74a5cc24ea3_34 e = .entryMet ↔ entryConditions check_b74a5cc24ea3_34 e :=
  entry_iff check_b74a5cc24ea3_34 e
example : tests check_b74a5cc24ea3_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
