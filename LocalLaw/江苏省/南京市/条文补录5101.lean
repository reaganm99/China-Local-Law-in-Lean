import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第十一条（节选）　列入市人大常委会会议议程的议案，在交付表决前，提议案机关或者提议案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_e6828a162da1_11 : Rule :=
  ⟨"市人大常委会会议", .standing, .motion, true, "提议案机关或者提议案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_e6828a162da1_11 (e : Evidence) :
    review check_e6828a162da1_11 e = .entryMet ↔ entryConditions check_e6828a162da1_11 e :=
  entry_iff check_e6828a162da1_11 e
example : tests check_e6828a162da1_11 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三十四条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_7790d977aa8b_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_7790d977aa8b_34 (e : Evidence) :
    review check_7790d977aa8b_34 e = .entryMet ↔ entryConditions check_7790d977aa8b_34 e :=
  entry_iff check_7790d977aa8b_34 e
example : tests check_7790d977aa8b_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_6e31a4b6b7a9_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_6e31a4b6b7a9_28 (e : Evidence) :
    review check_6e31a4b6b7a9_28 e = .entryMet ↔ entryConditions check_6e31a4b6b7a9_28 e :=
  entry_iff check_6e31a4b6b7a9_28 e
example : tests check_6e31a4b6b7a9_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_6e31a4b6b7a9_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_6e31a4b6b7a9_29 (e : Evidence) :
    review check_6e31a4b6b7a9_29 e = .entryMet ↔ entryConditions check_6e31a4b6b7a9_29 e :=
  entry_iff check_6e31a4b6b7a9_29 e
example : tests check_6e31a4b6b7a9_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_6e31a4b6b7a9_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_6e31a4b6b7a9_30 (e : Evidence) :
    review check_6e31a4b6b7a9_30 e = .entryMet ↔ entryConditions check_6e31a4b6b7a9_30 e :=
  entry_iff check_6e31a4b6b7a9_30 e
example : tests check_6e31a4b6b7a9_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
