import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十五条（节选）　列入常务委员会会议议程的议案，在交付表决前，提议案单位或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_8e9648ee3ad4_25 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提议案单位或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_8e9648ee3ad4_25 (e : Evidence) :
    review check_8e9648ee3ad4_25 e = .entryMet ↔ entryConditions check_8e9648ee3ad4_25 e :=
  entry_iff check_8e9648ee3ad4_25 e
example : tests check_8e9648ee3ad4_25 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十二条（节选）　列入会议议程的议案，由各代表团进行审议，主席团可以并交有关的专门委员会进行审议、提出报告，由主席团审议决定提交大会全体会议表决。
会议议程入口核对
-/
def check_98c09cfc92aa_32 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团进行审议，主席团可以并交有关的专门委员会进行审议、提出报告，由主席团审议决定提交大会全体会议表决"⟩
theorem rule_98c09cfc92aa_32 (e : Evidence) :
    review check_98c09cfc92aa_32 e = .entryMet ↔ entryConditions check_98c09cfc92aa_32 e :=
  entry_iff check_98c09cfc92aa_32 e
example : tests check_98c09cfc92aa_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十五条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报下次省人民代表大会会议备案或者提请下次省人民代表大会会议审议。
会议议程入口核对
-/
def check_98c09cfc92aa_35 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报下次省人民代表大会会议备案或者提请下次省人民代表大会会议审议"⟩
theorem rule_98c09cfc92aa_35 (e : Evidence) :
    review check_98c09cfc92aa_35 e = .entryMet ↔ entryConditions check_98c09cfc92aa_35 e :=
  entry_iff check_98c09cfc92aa_35 e
example : tests check_98c09cfc92aa_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十二条（节选）　列入省人民代表大会会议议程的法规案，有关专门委员会应当进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_3f94a88eb82f_12 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "有关专门委员会应当进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_3f94a88eb82f_12 (e : Evidence) :
    review check_3f94a88eb82f_12 e = .entryMet ↔ entryConditions check_3f94a88eb82f_12 e :=
  entry_iff check_3f94a88eb82f_12 e
example : tests check_3f94a88eb82f_12 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十六条（节选）　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_3f94a88eb82f_26 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经三次常务委员会会议审议后再交付表决"⟩
theorem rule_3f94a88eb82f_26 (e : Evidence) :
    review check_3f94a88eb82f_26 e = .entryMet ↔ entryConditions check_3f94a88eb82f_26 e :=
  entry_iff check_3f94a88eb82f_26 e
example : tests check_3f94a88eb82f_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十条（节选）　列入常务委员会会议议程的法规案，由法制委员会根据常务委员会组成人员、有关专门委员会的审议意见和各方面的意见，对法规案进行统一审议，提出修改情况的说明或者审议结果报告和法规草案修改稿，对重要的不同意见应当在修改情况的说明或者审议结果报告中予以说明。
会议议程入口核对
-/
def check_3f94a88eb82f_30 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由法制委员会根据常务委员会组成人员、有关专门委员会的审议意见和各方面的意见，对法规案进行统一审议，提出修改情况的说明或者审议结果报告和法规草案修改稿，对重要的不同意见应当在修改情况的说明或者审议结果报告中予以说明"⟩
theorem rule_3f94a88eb82f_30 (e : Evidence) :
    review check_3f94a88eb82f_30 e = .entryMet ↔ entryConditions check_3f94a88eb82f_30 e :=
  entry_iff check_3f94a88eb82f_30 e
example : tests check_3f94a88eb82f_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
