import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十条（节选）　列入会议议程的议案，提案人应当向大会全体会议作关于该议案的说明。
会议议程入口核对
-/
def check_b0c84ee8f95e_30 : Rule :=
  ⟨"会议", .contextual, .motion, false, "提案人应当向大会全体会议作关于该议案的说明"⟩
theorem rule_b0c84ee8f95e_30 (e : Evidence) :
    review check_b0c84ee8f95e_30 e = .entryMet ↔ entryConditions check_b0c84ee8f95e_30 e :=
  entry_iff check_b0c84ee8f95e_30 e
example : tests check_b0c84ee8f95e_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十二条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步调查研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下次会议备案或者提请自治区人民代表大会下次会议审议。
会议议程入口核对
-/
def check_b0c84ee8f95e_32 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步调查研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下次会议备案或者提请自治区人民代表大会下次会议审议"⟩
theorem rule_b0c84ee8f95e_32 (e : Evidence) :
    review check_b0c84ee8f95e_32 e = .entryMet ↔ entryConditions check_b0c84ee8f95e_32 e :=
  entry_iff check_b0c84ee8f95e_32 e
example : tests check_b0c84ee8f95e_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十三条（节选）　列入会议议程的议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
议程及表决前阶段核对
-/
def check_b0c84ee8f95e_33 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止"⟩
theorem rule_b0c84ee8f95e_33 (e : Evidence) :
    review check_b0c84ee8f95e_33 e = .entryMet ↔ entryConditions check_b0c84ee8f95e_33 e :=
  entry_iff check_b0c84ee8f95e_33 e
example : tests check_b0c84ee8f95e_33 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二十三条（节选）　列入自治区人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_0c4bde179be1_23 : Rule :=
  ⟨"自治区人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0c4bde179be1_23 (e : Evidence) :
    review check_0c4bde179be1_23 e = .entryMet ↔ entryConditions check_0c4bde179be1_23 e :=
  entry_iff check_0c4bde179be1_23 e
example : tests check_0c4bde179be1_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二十四条（节选）　列入自治区人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议。
会议议程入口核对
-/
def check_0c4bde179be1_24 : Rule :=
  ⟨"自治区人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议"⟩
theorem rule_0c4bde179be1_24 (e : Evidence) :
    review check_0c4bde179be1_24 e = .entryMet ↔ entryConditions check_0c4bde179be1_24 e :=
  entry_iff check_0c4bde179be1_24 e
example : tests check_0c4bde179be1_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，一般经两次常务委员会会议审议后即交付表决；
会议议程入口核对
-/
def check_0c4bde179be1_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般经两次常务委员会会议审议后即交付表决"⟩
theorem rule_0c4bde179be1_34 (e : Evidence) :
    review check_0c4bde179be1_34 e = .entryMet ↔ entryConditions check_0c4bde179be1_34 e :=
  entry_iff check_0c4bde179be1_34 e
example : tests check_0c4bde179be1_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
