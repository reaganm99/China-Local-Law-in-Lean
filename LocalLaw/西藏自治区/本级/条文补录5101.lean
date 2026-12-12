import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十八条（节选）　列入常务委员会会议议程的议案，由主任会议提请常务委员会会议表决。
会议议程入口核对
-/
def check_fa0928595963_38 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由主任会议提请常务委员会会议表决"⟩
theorem rule_fa0928595963_38 (e : Evidence) :
    review check_fa0928595963_38 e = .entryMet ↔ entryConditions check_fa0928595963_38 e :=
  entry_iff check_fa0928595963_38 e
example : tests check_fa0928595963_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十七条（节选）　列入会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_e0f536742ce6_27 : Rule :=
  ⟨"会议", .contextual, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_e0f536742ce6_27 (e : Evidence) :
    review check_e0f536742ce6_27 e = .entryMet ↔ entryConditions check_e0f536742ce6_27 e :=
  entry_iff check_e0f536742ce6_27 e
example : tests check_e0f536742ce6_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三十三条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下次会议备案或者提请自治区人民代表大会下次会议审议。
会议议程入口核对
-/
def check_e0f536742ce6_33 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下次会议备案或者提请自治区人民代表大会下次会议审议"⟩
theorem rule_e0f536742ce6_33 (e : Evidence) :
    review check_e0f536742ce6_33 e = .entryMet ↔ entryConditions check_e0f536742ce6_33 e :=
  entry_iff check_e0f536742ce6_33 e
example : tests check_e0f536742ce6_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二十四条（节选）　列入自治区人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_53969ad9ee78_24 : Rule :=
  ⟨"自治区人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_53969ad9ee78_24 (e : Evidence) :
    review check_53969ad9ee78_24 e = .entryMet ↔ entryConditions check_53969ad9ee78_24 e :=
  entry_iff check_53969ad9ee78_24 e
example : tests check_53969ad9ee78_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二十五条（节选）　列入自治区人民代表大会会议议程的法规案，由自治区人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_53969ad9ee78_25 : Rule :=
  ⟨"自治区人民代表大会会议", .congress, .regulation, false, "由自治区人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_53969ad9ee78_25 (e : Evidence) :
    review check_53969ad9ee78_25 e = .entryMet ↔ entryConditions check_53969ad9ee78_25 e :=
  entry_iff check_53969ad9ee78_25 e
example : tests check_53969ad9ee78_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_53969ad9ee78_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经三次常务委员会会议审议后再交付表决"⟩
theorem rule_53969ad9ee78_34 (e : Evidence) :
    review check_53969ad9ee78_34 e = .entryMet ↔ entryConditions check_53969ad9ee78_34 e :=
  entry_iff check_53969ad9ee78_34 e
example : tests check_53969ad9ee78_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，自治区人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当进行调研，听取各方面的意见。
会议议程入口核对
-/
def check_53969ad9ee78_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "自治区人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当进行调研，听取各方面的意见"⟩
theorem rule_53969ad9ee78_40 (e : Evidence) :
    review check_53969ad9ee78_40 e = .entryMet ↔ entryConditions check_53969ad9ee78_40 e :=
  entry_iff check_53969ad9ee78_40 e
example : tests check_53969ad9ee78_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第四十三条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理常务委员会组成人员的审议意见和各方面提出的意见以及其他有关资料，分送自治区人民代表大会法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_53969ad9ee78_43 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会工作机构应当收集整理常务委员会组成人员的审议意见和各方面提出的意见以及其他有关资料，分送自治区人民代表大会法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_53969ad9ee78_43 (e : Evidence) :
    review check_53969ad9ee78_43 e = .entryMet ↔ entryConditions check_53969ad9ee78_43 e :=
  entry_iff check_53969ad9ee78_43 e
example : tests check_53969ad9ee78_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
