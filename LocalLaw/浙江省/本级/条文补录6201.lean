import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十三条（节选）　省人民代表大会选举产生或者表决通过的国家工作人员，应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_c378060d1ceb_53 : Rule :=
  ⟨"省人民代表大会选举产生或者表决通过的国家工作人员，应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_c378060d1ceb_53 (e : Evidence) :
    review check_c378060d1ceb_53 e = .met ↔ fulfilled check_c378060d1ceb_53 e :=
  met_iff check_c378060d1ceb_53 e
example : tests check_c378060d1ceb_53 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第十七条（节选）　国家机关、社会团体、企业事业单位，有依法接收安置退役士兵的义务，在招收录用工作人员或者聘用职工时，同等条件下应当优先招收录用或者聘用退役士兵。
履行方式限定核对
-/
def check_bf0e4d708f81_17 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位，有依法接收安置退役士兵的义务，在招收录用工作人员或者聘用职工时，同等条件下应当", "招收录用或者聘用退役士兵", .priority, none⟩
theorem rule_bf0e4d708f81_17 (e : Evidence) :
    review check_bf0e4d708f81_17 e = .met ↔ fulfilled check_bf0e4d708f81_17 e :=
  met_iff check_bf0e4d708f81_17 e
example : tests check_bf0e4d708f81_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第三十三条（节选）　对符合司法救助和法律援助条件的老年人，人民法院等相关单位应当优先为其提供司法救助和法律援助。
履行方式限定核对
-/
def check_a606f180ae58_33 : Rule :=
  ⟨"对符合司法救助和法律援助条件的老年人，人民法院等相关单位应当", "为其提供司法救助和法律援助", .priority, none⟩
theorem rule_a606f180ae58_33 (e : Evidence) :
    review check_a606f180ae58_33 e = .met ↔ fulfilled check_a606f180ae58_33 e :=
  met_iff check_a606f180ae58_33 e
example : tests check_a606f180ae58_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三十九条（节选）　任何单位和个人发现管道事故，应当立即报警，
履行时间限定核对
-/
def check_2076f8be197a_39 : Rule :=
  ⟨"任何单位和个人发现管道事故，应当", "报警", .immediate, none⟩
theorem rule_2076f8be197a_39 (e : Evidence) :
    review check_2076f8be197a_39 e = .met ↔ fulfilled check_2076f8be197a_39 e :=
  met_iff check_2076f8be197a_39 e
example : tests check_2076f8be197a_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
