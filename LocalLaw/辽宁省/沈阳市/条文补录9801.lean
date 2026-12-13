import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第三十八条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_cbc36c1f145c_38 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，", "分组会议", none, "进行初步审议", false⟩
theorem rule_cbc36c1f145c_38 (e : Evidence) :
    review check_cbc36c1f145c_38 e = seen check_cbc36c1f145c_38 ↔
    e.scope check_cbc36c1f145c_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cbc36c1f145c_38.principal = .yes ∧ e.competent check_cbc36c1f145c_38.principal check_cbc36c1f145c_38.act = .yes ∧
    partnerStatus check_cbc36c1f145c_38 e = .yes ∧ e.recorded check_cbc36c1f145c_38.act = .yes :=
  seen_iff check_cbc36c1f145c_38 e
example : tests check_cbc36c1f145c_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第五条（节选）　市人民政府有关主管部门应在市人民代表大会会议举行的一个月前，就年度国民经济和社会发展计划执行情况与计划安排的主要内容，向市人民代表大会财政经济委员会和有关的专门委员会汇报，由财政经济委员会进行初步审查。
办理事项与权限核对
-/
def check_aec289d514b4_5 : Rule :=
  ⟨"市人民政府有关主管部门应在市人民代表大会会议举行的一个月前，就年度国民经济和社会发展计划执行情况与计划安排的主要内容，向市人民代表大会财政经济委员会和有关的专门委员会汇报，", "财政经济委员会", none, "进行初步审查", false⟩
theorem rule_aec289d514b4_5 (e : Evidence) :
    review check_aec289d514b4_5 e = seen check_aec289d514b4_5 ↔
    e.scope check_aec289d514b4_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_aec289d514b4_5.principal = .yes ∧ e.competent check_aec289d514b4_5.principal check_aec289d514b4_5.act = .yes ∧
    partnerStatus check_aec289d514b4_5 e = .yes ∧ e.recorded check_aec289d514b4_5.act = .yes :=
  seen_iff check_aec289d514b4_5 e
example : tests check_aec289d514b4_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第六条（节选）　市人民政府有关主管部门应在市人民代表大会会议举行的两个月前，就中、长期国民经济和社会发展计划草案的主要内容，向市人民代表大会财政经济委员会和有关的专门委员会汇报，由财政经济委员会进行初步审查。
办理事项与权限核对
-/
def check_aec289d514b4_6 : Rule :=
  ⟨"市人民政府有关主管部门应在市人民代表大会会议举行的两个月前，就中、长期国民经济和社会发展计划草案的主要内容，向市人民代表大会财政经济委员会和有关的专门委员会汇报，", "财政经济委员会", none, "进行初步审查", false⟩
theorem rule_aec289d514b4_6 (e : Evidence) :
    review check_aec289d514b4_6 e = seen check_aec289d514b4_6 ↔
    e.scope check_aec289d514b4_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_aec289d514b4_6.principal = .yes ∧ e.competent check_aec289d514b4_6.principal check_aec289d514b4_6.act = .yes ∧
    partnerStatus check_aec289d514b4_6 e = .yes ∧ e.recorded check_aec289d514b4_6.act = .yes :=
  seen_iff check_aec289d514b4_6 e
example : tests check_aec289d514b4_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第十八条（节选）　《工会劳动法律监督意见书》、《工会劳动法律监督建议书》和《工会劳动法律监督委托书》文本由市总工会统一制定。
办理事项与权限核对
-/
def check_fe5935cf430c_18 : Rule :=
  ⟨"《工会劳动法律监督意见书》、《工会劳动法律监督建议书》和《工会劳动法律监督委托书》文本", "市总工会", none, "统一制定", false⟩
theorem rule_fe5935cf430c_18 (e : Evidence) :
    review check_fe5935cf430c_18 e = seen check_fe5935cf430c_18 ↔
    e.scope check_fe5935cf430c_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fe5935cf430c_18.principal = .yes ∧ e.competent check_fe5935cf430c_18.principal check_fe5935cf430c_18.act = .yes ∧
    partnerStatus check_fe5935cf430c_18 e = .yes ∧ e.recorded check_fe5935cf430c_18.act = .yes :=
  seen_iff check_fe5935cf430c_18 e
example : tests check_fe5935cf430c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十七条（节选）　具体办法由市人民政府制定。
办理事项与权限核对
-/
def check_b8507bae058c_27 : Rule :=
  ⟨"具体办法", "市人民政府", none, "制定", false⟩
theorem rule_b8507bae058c_27 (e : Evidence) :
    review check_b8507bae058c_27 e = seen check_b8507bae058c_27 ↔
    e.scope check_b8507bae058c_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b8507bae058c_27.principal = .yes ∧ e.competent check_b8507bae058c_27.principal check_b8507bae058c_27.act = .yes ∧
    partnerStatus check_b8507bae058c_27 e = .yes ∧ e.recorded check_b8507bae058c_27.act = .yes :=
  seen_iff check_b8507bae058c_27 e
example : tests check_b8507bae058c_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十五条（节选）　在建筑工程保修期内，建筑物的供热设施由建设单位负责管理与维修。
办理事项与权限核对
-/
def check_8bc4ec1029c8_15 : Rule :=
  ⟨"在建筑工程保修期内，建筑物的供热设施", "建设单位", none, "负责管理与维修", false⟩
theorem rule_8bc4ec1029c8_15 (e : Evidence) :
    review check_8bc4ec1029c8_15 e = seen check_8bc4ec1029c8_15 ↔
    e.scope check_8bc4ec1029c8_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8bc4ec1029c8_15.principal = .yes ∧ e.competent check_8bc4ec1029c8_15.principal check_8bc4ec1029c8_15.act = .yes ∧
    partnerStatus check_8bc4ec1029c8_15 e = .yes ∧ e.recorded check_8bc4ec1029c8_15.act = .yes :=
  seen_iff check_8bc4ec1029c8_15 e
example : tests check_8bc4ec1029c8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第三十六条（节选）　对在科普工作中做出突出贡献或者对科普事业捐资数额较大的组织和个人，由各级人民政府予以表彰和奖励。
办理事项与权限核对
-/
def check_8911e70accc4_36 : Rule :=
  ⟨"对在科普工作中做出突出贡献或者对科普事业捐资数额较大的组织和个人，", "各级人民政府", none, "予以表彰和奖励", false⟩
theorem rule_8911e70accc4_36 (e : Evidence) :
    review check_8911e70accc4_36 e = seen check_8911e70accc4_36 ↔
    e.scope check_8911e70accc4_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8911e70accc4_36.principal = .yes ∧ e.competent check_8911e70accc4_36.principal check_8911e70accc4_36.act = .yes ∧
    partnerStatus check_8911e70accc4_36 e = .yes ∧ e.recorded check_8911e70accc4_36.act = .yes :=
  seen_iff check_8911e70accc4_36 e
example : tests check_8911e70accc4_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
