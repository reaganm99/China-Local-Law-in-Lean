import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_deea71102baa_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_deea71102baa_23 (e : Evidence) :
    review check_deea71102baa_23 e = .entryMet ↔ entryConditions check_deea71102baa_23 e :=
  entry_iff check_deea71102baa_23 e
example : tests check_deea71102baa_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_deea71102baa_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_deea71102baa_24 (e : Evidence) :
    review check_deea71102baa_24 e = .entryMet ↔ entryConditions check_deea71102baa_24 e :=
  entry_iff check_deea71102baa_24 e
example : tests check_deea71102baa_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿。
会议议程入口核对
-/
def check_deea71102baa_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_deea71102baa_25 (e : Evidence) :
    review check_deea71102baa_25 e = .entryMet ↔ entryConditions check_deea71102baa_25 e :=
  entry_iff check_deea71102baa_25 e
example : tests check_deea71102baa_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_deea71102baa_36 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_deea71102baa_36 (e : Evidence) :
    review check_deea71102baa_36 e = .entryMet ↔ entryConditions check_deea71102baa_36 e :=
  entry_iff check_deea71102baa_36 e
example : tests check_deea71102baa_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构负责汇总、收集整理常务委员会组成人员的审议意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_deea71102baa_44 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作机构负责汇总、收集整理常务委员会组成人员的审议意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_deea71102baa_44 (e : Evidence) :
    review check_deea71102baa_44 e = .entryMet ↔ entryConditions check_deea71102baa_44 e :=
  entry_iff check_deea71102baa_44 e
example : tests check_deea71102baa_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
