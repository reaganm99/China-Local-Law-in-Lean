import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的议案，在审议中有重大问题需要进一步研究的，由主席团提出，经大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_afc2181346ad_33 : Rule :=
  ⟨"市人民代表大会会议", .congress, .motion, false, "在审议中有重大问题需要进一步研究的，由主席团提出，经大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_afc2181346ad_33 (e : Evidence) :
    review check_afc2181346ad_33 e = .entryMet ↔ entryConditions check_afc2181346ad_33 e :=
  entry_iff check_afc2181346ad_33 e
example : tests check_afc2181346ad_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见，应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_2f5eb3d9452c_16 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见，应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_2f5eb3d9452c_16 (e : Evidence) :
    review check_2f5eb3d9452c_16 e = .entryMet ↔ entryConditions check_2f5eb3d9452c_16 e :=
  entry_iff check_2f5eb3d9452c_16 e
example : tests check_2f5eb3d9452c_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_2f5eb3d9452c_18 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_2f5eb3d9452c_18 (e : Evidence) :
    review check_2f5eb3d9452c_18 e = .entryMet ↔ entryConditions check_2f5eb3d9452c_18 e :=
  entry_iff check_2f5eb3d9452c_18 e
example : tests check_2f5eb3d9452c_18 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三十七条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_2f5eb3d9452c_37 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_2f5eb3d9452c_37 (e : Evidence) :
    review check_2f5eb3d9452c_37 e = .entryMet ↔ entryConditions check_2f5eb3d9452c_37 e :=
  entry_iff check_2f5eb3d9452c_37 e
example : tests check_2f5eb3d9452c_37 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
