import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_ad2f08168a05_20 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_ad2f08168a05_20 (e : Evidence) :
    review check_ad2f08168a05_20 e = .entryMet ↔ entryConditions check_ad2f08168a05_20 e :=
  entry_iff check_ad2f08168a05_20 e
example : tests check_ad2f08168a05_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关委员会的审议意见予以修改完善，进行统一审议，向主席团提出地方性法规草案修改稿和审议结果的报告，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_ad2f08168a05_21 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关委员会的审议意见予以修改完善，进行统一审议，向主席团提出地方性法规草案修改稿和审议结果的报告，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_ad2f08168a05_21 (e : Evidence) :
    review check_ad2f08168a05_21 e = .entryMet ↔ entryConditions check_ad2f08168a05_21 e :=
  entry_iff check_ad2f08168a05_21 e
example : tests check_ad2f08168a05_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_ad2f08168a05_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_ad2f08168a05_23 (e : Evidence) :
    review check_ad2f08168a05_23 e = .entryMet ↔ entryConditions check_ad2f08168a05_23 e :=
  entry_iff check_ad2f08168a05_23 e
example : tests check_ad2f08168a05_23 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十五条（节选）　列入会议议程的地方性法规案，大会听取提案人说明后，交由各代表团审议，法制委员会根据各代表团的审议意见予以修改完善，进行统一审议，提出法规草案修改稿和审议结果的报告，经主席团会议审议通过后，提出地方性法规草案表决稿，印发会议，由主席团决定提请大会全体会议表决。
会议议程入口核对
-/
def check_2a43a59234a9_35 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "大会听取提案人说明后，交由各代表团审议，法制委员会根据各代表团的审议意见予以修改完善，进行统一审议，提出法规草案修改稿和审议结果的报告，经主席团会议审议通过后，提出地方性法规草案表决稿，印发会议，由主席团决定提请大会全体会议表决"⟩
theorem rule_2a43a59234a9_35 (e : Evidence) :
    review check_2a43a59234a9_35 e = .entryMet ↔ entryConditions check_2a43a59234a9_35 e :=
  entry_iff check_2a43a59234a9_35 e
example : tests check_2a43a59234a9_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十八条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_2a43a59234a9_38 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_2a43a59234a9_38 (e : Evidence) :
    review check_2a43a59234a9_38 e = .entryMet ↔ entryConditions check_2a43a59234a9_38 e :=
  entry_iff check_2a43a59234a9_38 e
example : tests check_2a43a59234a9_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
