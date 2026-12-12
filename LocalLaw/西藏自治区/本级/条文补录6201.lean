import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十五条（节选）　人民调解委员会委员任期届满，应当及时改选，
履行时间限定核对
-/
def check_396b79cd5006_15 : Rule :=
  ⟨"人民调解委员会委员任期届满，应当", "改选", .timely, none⟩
theorem rule_396b79cd5006_15 (e : Evidence) :
    review check_396b79cd5006_15 e = .met ↔ fulfilled check_396b79cd5006_15 e :=
  met_iff check_396b79cd5006_15 e
example : tests check_396b79cd5006_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十一条（节选）　宗教团体、宗教院校、宗教活动场所各项收入应当及时入账，
履行时间限定核对
-/
def check_72b689561d53_51 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所各项收入应当", "入账", .timely, none⟩
theorem rule_72b689561d53_51 (e : Evidence) :
    review check_72b689561d53_51 e = .met ↔ fulfilled check_72b689561d53_51 e :=
  met_iff check_72b689561d53_51 e
example : tests check_72b689561d53_51 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十九条（节选）　农牧民专业合作社解散、破产清算的，在清偿债务后如有剩余财产，剩余财产中国家财政直接补助形成的财产，应当优先划转至原农牧民专业合作社所在地的其他农牧民专业合作社，
履行方式限定核对
-/
def check_d65b11640eb8_19 : Rule :=
  ⟨"农牧民专业合作社解散、破产清算的，在清偿债务后如有剩余财产，剩余财产中国家财政直接补助形成的财产，应当", "划转至原农牧民专业合作社所在地的其他农牧民专业合作社", .priority, none⟩
theorem rule_d65b11640eb8_19 (e : Evidence) :
    review check_d65b11640eb8_19 e = .met ↔ fulfilled check_d65b11640eb8_19 e :=
  met_iff check_d65b11640eb8_19 e
example : tests check_d65b11640eb8_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第十四条（节选）　任期届满应当及时换届。
履行时间限定核对
-/
def check_6b3e1c481ee2_14 : Rule :=
  ⟨"任期届满应当", "换届", .timely, none⟩
theorem rule_6b3e1c481ee2_14 (e : Evidence) :
    review check_6b3e1c481ee2_14 e = .met ↔ fulfilled check_6b3e1c481ee2_14 e :=
  met_iff check_6b3e1c481ee2_14 e
example : tests check_6b3e1c481ee2_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第十二条（节选）　用人单位通过人才市场、劳动力市场招聘人员，应当优先录用取得职业教育学业证书、培训证书或职业资格证书的人员。
履行方式限定核对
-/
def check_35d7427320a8_12 : Rule :=
  ⟨"用人单位通过人才市场、劳动力市场招聘人员，应当", "录用取得职业教育学业证书、培训证书或职业资格证书的人员", .priority, none⟩
theorem rule_35d7427320a8_12 (e : Evidence) :
    review check_35d7427320a8_12 e = .met ↔ fulfilled check_35d7427320a8_12 e :=
  met_iff check_35d7427320a8_12 e
example : tests check_35d7427320a8_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十八条（节选）　同等条件下，应当优先在草原所有权单位内部转让，
履行方式限定核对
-/
def check_8d22e6f31869_18 : Rule :=
  ⟨"同等条件下，应当", "在草原所有权单位内部转让", .priority, none⟩
theorem rule_8d22e6f31869_18 (e : Evidence) :
    review check_8d22e6f31869_18 e = .met ↔ fulfilled check_8d22e6f31869_18 e :=
  met_iff check_8d22e6f31869_18 e
example : tests check_8d22e6f31869_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十八条（节选）　未成年人的父母或者其他监护人发现未成年人有不良行为的，应当及时制止、批评管教，
履行时间限定核对
-/
def check_b7d1c1323c52_18 : Rule :=
  ⟨"未成年人的父母或者其他监护人发现未成年人有不良行为的，应当", "制止、批评管教", .timely, none⟩
theorem rule_b7d1c1323c52_18 (e : Evidence) :
    review check_b7d1c1323c52_18 e = .met ↔ fulfilled check_b7d1c1323c52_18 e :=
  met_iff check_b7d1c1323c52_18 e
example : tests check_b7d1c1323c52_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十五条（节选）　保护范围和建设控制地带内新建的建（构）筑物等，危害文物安全、破坏历史风貌和影响视线廊的，文物行政部门应当及时制止，
履行时间限定核对
-/
def check_bc75d3aab00d_15 : Rule :=
  ⟨"保护范围和建设控制地带内新建的建（构）筑物等，危害文物安全、破坏历史风貌和影响视线廊的，文物行政部门应当", "制止", .timely, none⟩
theorem rule_bc75d3aab00d_15 (e : Evidence) :
    review check_bc75d3aab00d_15 e = .met ↔ fulfilled check_bc75d3aab00d_15 e :=
  met_iff check_bc75d3aab00d_15 e
example : tests check_bc75d3aab00d_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第三十一条（节选）　国家机关、社会团体、企业事业单位在招录公务员、招聘人员以及学校招生时，在同等条件下应当优先录用、聘用、录取有良好志愿服务表现的志愿者。
履行方式限定核对
-/
def check_4981980315b6_31 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位在招录公务员、招聘人员以及学校招生时，在同等条件下应当", "录用、聘用、录取有良好志愿服务表现的志愿者", .priority, none⟩
theorem rule_4981980315b6_31 (e : Evidence) :
    review check_4981980315b6_31 e = .met ↔ fulfilled check_4981980315b6_31 e :=
  met_iff check_4981980315b6_31 e
example : tests check_4981980315b6_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第十八条（节选）　对发现的问题应当及时纠正，
履行时间限定核对
-/
def check_cc96109000b4_18 : Rule :=
  ⟨"对发现的问题应当", "纠正", .timely, none⟩
theorem rule_cc96109000b4_18 (e : Evidence) :
    review check_cc96109000b4_18 e = .met ↔ fulfilled check_cc96109000b4_18 e :=
  met_iff check_cc96109000b4_18 e
example : tests check_cc96109000b4_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第七十七条（节选）　收到检举和控告的机关应当及时处理。
履行时间限定核对
-/
def check_88912db05c36_77 : Rule :=
  ⟨"收到检举和控告的机关应当", "处理", .timely, none⟩
theorem rule_88912db05c36_77 (e : Evidence) :
    review check_88912db05c36_77 e = .met ↔ fulfilled check_88912db05c36_77 e :=
  met_iff check_88912db05c36_77 e
example : tests check_88912db05c36_77 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
