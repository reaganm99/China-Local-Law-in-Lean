import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_5839faa4836e_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_5839faa4836e_30 (e : Evidence) :
    review check_5839faa4836e_30 e = .entryMet ↔ entryConditions check_5839faa4836e_30 e :=
  entry_iff check_5839faa4836e_30 e
example : tests check_5839faa4836e_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议修改报告和地方性法规草案修改稿，对重要的不同意见应当在审议修改报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_5839faa4836e_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议修改报告和地方性法规草案修改稿，对重要的不同意见应当在审议修改报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_5839faa4836e_31 (e : Evidence) :
    review check_5839faa4836e_31 e = .entryMet ↔ entryConditions check_5839faa4836e_31 e :=
  entry_iff check_5839faa4836e_31 e
example : tests check_5839faa4836e_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第三十八条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_5839faa4836e_38 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_5839faa4836e_38 (e : Evidence) :
    review check_5839faa4836e_38 e = .entryMet ↔ entryConditions check_5839faa4836e_38 e :=
  entry_iff check_5839faa4836e_38 e
example : tests check_5839faa4836e_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第四十三条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会、常务委员会工作机构或者办事机构应当听取各方面的意见。
会议议程入口核对
-/
def check_5839faa4836e_43 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "法制委员会、有关专门委员会、常务委员会工作机构或者办事机构应当听取各方面的意见"⟩
theorem rule_5839faa4836e_43 (e : Evidence) :
    review check_5839faa4836e_43 e = .entryMet ↔ entryConditions check_5839faa4836e_43 e :=
  entry_iff check_5839faa4836e_43 e
example : tests check_5839faa4836e_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
