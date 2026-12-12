import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二十七条（节选）　列入会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_3416fc61315e_27 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_3416fc61315e_27 (e : Evidence) :
    review check_3416fc61315e_27 e = .entryMet ↔ entryConditions check_3416fc61315e_27 e :=
  entry_iff check_3416fc61315e_27 e
example : tests check_3416fc61315e_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二十八条（节选）　列入会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_3416fc61315e_28 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_3416fc61315e_28 (e : Evidence) :
    review check_3416fc61315e_28 e = .entryMet ↔ entryConditions check_3416fc61315e_28 e :=
  entry_iff check_3416fc61315e_28 e
example : tests check_3416fc61315e_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第五十一条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关专门委员会，并根据需要印发常务委员会会议。
会议议程入口核对
-/
def check_3416fc61315e_51 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关专门委员会，并根据需要印发常务委员会会议"⟩
theorem rule_3416fc61315e_51 (e : Evidence) :
    review check_3416fc61315e_51 e = .entryMet ↔ entryConditions check_3416fc61315e_51 e :=
  entry_iff check_3416fc61315e_51 e
example : tests check_3416fc61315e_51 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
