import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十九条（节选）　列入代表大会会议议程的法规案，代表大会全体会议听取常务委员会或者提案人的说明以后，由各代表团进行审议。
会议议程入口核对
-/
def check_c870e5fa9ef4_19 : Rule :=
  ⟨"代表大会会议", .congress, .regulation, false, "代表大会全体会议听取常务委员会或者提案人的说明以后，由各代表团进行审议"⟩
theorem rule_c870e5fa9ef4_19 (e : Evidence) :
    review check_c870e5fa9ef4_19 e = .entryMet ↔ entryConditions check_c870e5fa9ef4_19 e :=
  entry_iff check_c870e5fa9ef4_19 e
example : tests check_c870e5fa9ef4_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十七条（节选）　列入常务委员会会议议程的法规案，一般应当是常务委员会年度立法计划项目，并经三次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_c870e5fa9ef4_27 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当是常务委员会年度立法计划项目，并经三次常务委员会会议审议后交付表决"⟩
theorem rule_c870e5fa9ef4_27 (e : Evidence) :
    review check_c870e5fa9ef4_27 e = .entryMet ↔ entryConditions check_c870e5fa9ef4_27 e :=
  entry_iff check_c870e5fa9ef4_27 e
example : tests check_c870e5fa9ef4_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十九条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者部分修改的法规案，各方面的意见比较一致的，也可以经一次常务委员会会议审议即交付表决。
会议议程入口核对
-/
def check_c870e5fa9ef4_29 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "调整事项较为单一或者部分修改的法规案，各方面的意见比较一致的，也可以经一次常务委员会会议审议即交付表决"⟩
theorem rule_c870e5fa9ef4_29 (e : Evidence) :
    review check_c870e5fa9ef4_29 e = .entryMet ↔ entryConditions check_c870e5fa9ef4_29 e :=
  entry_iff check_c870e5fa9ef4_29 e
example : tests check_c870e5fa9ef4_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作委员会应当收集整理分组审议或者审查的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_c870e5fa9ef4_36 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作委员会应当收集整理分组审议或者审查的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_c870e5fa9ef4_36 (e : Evidence) :
    review check_c870e5fa9ef4_36 e = .entryMet ↔ entryConditions check_c870e5fa9ef4_36 e :=
  entry_iff check_c870e5fa9ef4_36 e
example : tests check_c870e5fa9ef4_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
