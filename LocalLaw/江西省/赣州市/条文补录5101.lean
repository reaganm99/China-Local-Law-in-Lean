import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十八条（节选）　列入会议议程的法规案，审议和表决按照《赣州市立法条例》的规定进行。
会议议程入口核对
-/
def check_f0f6c9e5c15a_28 : Rule :=
  ⟨"会议", .contextual, .regulation, false, "审议和表决按照《赣州市立法条例》的规定进行"⟩
theorem rule_f0f6c9e5c15a_28 (e : Evidence) :
    review check_f0f6c9e5c15a_28 e = .entryMet ↔ entryConditions check_f0f6c9e5c15a_28 e :=
  entry_iff check_f0f6c9e5c15a_28 e
example : tests check_f0f6c9e5c15a_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_f0f6c9e5c15a_30 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_f0f6c9e5c15a_30 (e : Evidence) :
    review check_f0f6c9e5c15a_30 e = .entryMet ↔ entryConditions check_f0f6c9e5c15a_30 e :=
  entry_iff check_f0f6c9e5c15a_30 e
example : tests check_f0f6c9e5c15a_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，在大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_b2672f70f034_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "在大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_b2672f70f034_23 (e : Evidence) :
    review check_b2672f70f034_23 e = .entryMet ↔ entryConditions check_b2672f70f034_23 e :=
  entry_iff check_b2672f70f034_23 e
example : tests check_b2672f70f034_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出意见，并印发会议。
会议议程入口核对
-/
def check_b2672f70f034_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出意见，并印发会议"⟩
theorem rule_b2672f70f034_24 (e : Evidence) :
    review check_b2672f70f034_24 e = .entryMet ↔ entryConditions check_b2672f70f034_24 e :=
  entry_iff check_b2672f70f034_24 e
example : tests check_b2672f70f034_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_b2672f70f034_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_b2672f70f034_25 (e : Evidence) :
    review check_b2672f70f034_25 e = .entryMet ↔ entryConditions check_b2672f70f034_25 e :=
  entry_iff check_b2672f70f034_25 e
example : tests check_b2672f70f034_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，由有关的专门委员会或者常务委员会有关工作机构进行审议或者审查，提出意见，印发常务委员会会议。
会议议程入口核对
-/
def check_b2672f70f034_36 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由有关的专门委员会或者常务委员会有关工作机构进行审议或者审查，提出意见，印发常务委员会会议"⟩
theorem rule_b2672f70f034_36 (e : Evidence) :
    review check_b2672f70f034_36 e = .entryMet ↔ entryConditions check_b2672f70f034_36 e :=
  entry_iff check_b2672f70f034_36 e
example : tests check_b2672f70f034_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，由常务委员会主任会议向常务委员会报告，对该法规案的审议即行终止。
会议议程入口核对
-/
def check_b2672f70f034_47 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，由常务委员会主任会议向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_b2672f70f034_47 (e : Evidence) :
    review check_b2672f70f034_47 e = .entryMet ↔ entryConditions check_b2672f70f034_47 e :=
  entry_iff check_b2672f70f034_47 e
example : tests check_b2672f70f034_47 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
