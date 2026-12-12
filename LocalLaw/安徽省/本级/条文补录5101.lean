import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十二条（节选）　列入省人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_f6f074ff7291_12 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_f6f074ff7291_12 (e : Evidence) :
    review check_f6f074ff7291_12 e = .entryMet ↔ entryConditions check_f6f074ff7291_12 e :=
  entry_iff check_f6f074ff7291_12 e
example : tests check_f6f074ff7291_12 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十九条（节选）　列入常务委员会会议议程的法规案，对审议中的重要问题，有关专门委员会或者工作委员会应当进行调查研究，提出意见，印发常务委员会会议。
会议议程入口核对
-/
def check_f6f074ff7291_29 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "对审议中的重要问题，有关专门委员会或者工作委员会应当进行调查研究，提出意见，印发常务委员会会议"⟩
theorem rule_f6f074ff7291_29 (e : Evidence) :
    review check_f6f074ff7291_29 e = .entryMet ↔ entryConditions check_f6f074ff7291_29 e :=
  entry_iff check_f6f074ff7291_29 e
example : tests check_f6f074ff7291_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案，常务委员会有关工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会、有关专门委员会或者工作委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_f6f074ff7291_42 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会有关工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会、有关专门委员会或者工作委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_f6f074ff7291_42 (e : Evidence) :
    review check_f6f074ff7291_42 e = .entryMet ↔ entryConditions check_f6f074ff7291_42 e :=
  entry_iff check_f6f074ff7291_42 e
example : tests check_f6f074ff7291_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_718df954bca4_40 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_718df954bca4_40 (e : Evidence) :
    review check_718df954bca4_40 e = .entryMet ↔ entryConditions check_718df954bca4_40 e :=
  entry_iff check_718df954bca4_40 e
example : tests check_718df954bca4_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第八条（节选）　列入会议议程的议案，在交付大会表决前，提出议案的代表要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
议程及表决前阶段核对
-/
def check_18ed021294cb_8 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提出议案的代表要求撤回的，经主席团同意，会议对该项议案的审议即行终止"⟩
theorem rule_18ed021294cb_8 (e : Evidence) :
    review check_18ed021294cb_8 e = .entryMet ↔ entryConditions check_18ed021294cb_8 e :=
  entry_iff check_18ed021294cb_8 e
example : tests check_18ed021294cb_8 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
