import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十条（节选）　代表资格审查委员会主任委员、副主任委员、委员出缺时，应当及时补充，
履行时间限定核对
-/
def check_645dd113abd4_10 : Rule :=
  ⟨"代表资格审查委员会主任委员、副主任委员、委员出缺时，应当", "补充", .timely, none⟩
theorem rule_645dd113abd4_10 (e : Evidence) :
    review check_645dd113abd4_10 e = .met ↔ fulfilled check_645dd113abd4_10 e :=
  met_iff check_645dd113abd4_10 e
example : tests check_645dd113abd4_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三十九条（节选）　对不属于人力资源社会保障部门职责的，应当及时移送有权处理的部门处理并告知举报投诉人。
履行时间限定核对
-/
def check_7dddee3249dd_39 : Rule :=
  ⟨"对不属于人力资源社会保障部门职责的，应当", "移送有权处理的部门处理并告知举报投诉人", .timely, none⟩
theorem rule_7dddee3249dd_39 (e : Evidence) :
    review check_7dddee3249dd_39 e = .met ↔ fulfilled check_7dddee3249dd_39 e :=
  met_iff check_7dddee3249dd_39 e
example : tests check_7dddee3249dd_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十四条（节选）　列入常务委员会会议议程的任免案，在交付表决前，提请机关要求撤回的，应当书面说明理由，
履行方式限定核对
-/
def check_8b1f4985a375_14 : Rule :=
  ⟨"列入常务委员会会议议程的任免案，在交付表决前，提请机关要求撤回的，应当", "说明理由", .written, none⟩
theorem rule_8b1f4985a375_14 (e : Evidence) :
    review check_8b1f4985a375_14 e = .met ↔ fulfilled check_8b1f4985a375_14 e :=
  met_iff check_8b1f4985a375_14 e
example : tests check_8b1f4985a375_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第五十一条（节选）　常务委员会通过的地方性法规、决议、决定，发布的公告，以及地方性法规草案的说明、审议结果报告、人事任免等，应当及时在省人民代表大会常务委员会公报和省人民代表大会常务委员会网站上刊载。
履行时间限定核对
-/
def check_fce6857bffaa_51 : Rule :=
  ⟨"常务委员会通过的地方性法规、决议、决定，发布的公告，以及地方性法规草案的说明、审议结果报告、人事任免等，应当", "在省人民代表大会常务委员会公报和省人民代表大会常务委员会网站上刊载", .timely, none⟩
theorem rule_fce6857bffaa_51 (e : Evidence) :
    review check_fce6857bffaa_51 e = .met ↔ fulfilled check_fce6857bffaa_51 e :=
  met_iff check_fce6857bffaa_51 e
example : tests check_fce6857bffaa_51 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六十八条（节选）　省人民代表大会通过的地方性法规、决议、决定，发布的公告，以及地方性法规草案的说明、审议结果报告等，应当及时在省人民代表大会常务委员会公报和省人民代表大会常务委员会网站上刊载。
履行时间限定核对
-/
def check_43e1d2b81e64_68 : Rule :=
  ⟨"省人民代表大会通过的地方性法规、决议、决定，发布的公告，以及地方性法规草案的说明、审议结果报告等，应当", "在省人民代表大会常务委员会公报和省人民代表大会常务委员会网站上刊载", .timely, none⟩
theorem rule_43e1d2b81e64_68 (e : Evidence) :
    review check_43e1d2b81e64_68 e = .met ↔ fulfilled check_43e1d2b81e64_68 e :=
  met_iff check_43e1d2b81e64_68 e
example : tests check_43e1d2b81e64_68 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第七条（节选）　劳动保障行政部门对工会提出的处理请求，应当及时办理。
履行时间限定核对
-/
def check_507fe8d4dca0_7 : Rule :=
  ⟨"劳动保障行政部门对工会提出的处理请求，应当", "办理", .timely, none⟩
theorem rule_507fe8d4dca0_7 (e : Evidence) :
    review check_507fe8d4dca0_7 e = .met ↔ fulfilled check_507fe8d4dca0_7 e :=
  met_iff check_507fe8d4dca0_7 e
example : tests check_507fe8d4dca0_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第二十三条（节选）　对符合廉租住房、公共租赁住房和经济适用住房保障条件的城市见义勇为人员家庭，应当优先纳入住房保障体系，
履行方式限定核对
-/
def check_d780a4c143d3_23 : Rule :=
  ⟨"对符合廉租住房、公共租赁住房和经济适用住房保障条件的城市见义勇为人员家庭，应当", "纳入住房保障体系", .priority, none⟩
theorem rule_d780a4c143d3_23 (e : Evidence) :
    review check_d780a4c143d3_23 e = .met ↔ fulfilled check_d780a4c143d3_23 e :=
  met_iff check_d780a4c143d3_23 e
example : tests check_d780a4c143d3_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第三十条（节选）　选任审理未成年人案件的陪审员，应当优先邀请未成年人保护工作机构等有关组织的人员担任。
履行方式限定核对
-/
def check_af323d6bc0c2_30 : Rule :=
  ⟨"选任审理未成年人案件的陪审员，应当", "邀请未成年人保护工作机构等有关组织的人员担任", .priority, none⟩
theorem rule_af323d6bc0c2_30 (e : Evidence) :
    review check_af323d6bc0c2_30 e = .met ↔ fulfilled check_af323d6bc0c2_30 e :=
  met_iff check_af323d6bc0c2_30 e
example : tests check_af323d6bc0c2_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第十四条（节选）　对从事特殊教育的教师在晋级、晋职、评优、业务培训等方面应当优先考虑。
履行方式限定核对
-/
def check_2bc7a145b9b5_14 : Rule :=
  ⟨"对从事特殊教育的教师在晋级、晋职、评优、业务培训等方面应当", "考虑", .priority, none⟩
theorem rule_2bc7a145b9b5_14 (e : Evidence) :
    review check_2bc7a145b9b5_14 e = .met ↔ fulfilled check_2bc7a145b9b5_14 e :=
  met_iff check_2bc7a145b9b5_14 e
example : tests check_2bc7a145b9b5_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第三十条（节选）　供气设施管理单位应定期检查供气设施，出现泄漏必须立即维修。
履行时间限定核对
-/
def check_af4bfef039e4_30 : Rule :=
  ⟨"供气设施管理单位应定期检查供气设施，出现泄漏必须", "维修", .immediate, none⟩
theorem rule_af4bfef039e4_30 (e : Evidence) :
    review check_af4bfef039e4_30 e = .met ↔ fulfilled check_af4bfef039e4_30 e :=
  met_iff check_af4bfef039e4_30 e
example : tests check_af4bfef039e4_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第十四条（节选）　总河长、河长应当定期开展巡河，
履行时间限定核对
-/
def check_a4039624d036_14 : Rule :=
  ⟨"总河长、河长应当", "开展巡河", .periodic, none⟩
theorem rule_a4039624d036_14 (e : Evidence) :
    review check_a4039624d036_14 e = .met ↔ fulfilled check_a4039624d036_14 e :=
  met_iff check_a4039624d036_14 e
example : tests check_a4039624d036_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十三条（节选）　渔船之间发生交通事故，由渔港监督机构负责查明原因，判明责任，当事人必须如实提供与事故有关的情况。
履行方式限定核对
-/
def check_4b4d8eff6f11_43 : Rule :=
  ⟨"渔船之间发生交通事故，由渔港监督机构负责查明原因，判明责任，当事人必须", "提供与事故有关的情况", .truthful, none⟩
theorem rule_4b4d8eff6f11_43 (e : Evidence) :
    review check_4b4d8eff6f11_43 e = .met ↔ fulfilled check_4b4d8eff6f11_43 e :=
  met_iff check_4b4d8eff6f11_43 e
example : tests check_4b4d8eff6f11_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十八条（节选）　工会工作人员不履行维护职工合法权益职责的，职工有权向上级工会提出申诉，上级工会应当及时处理。
履行时间限定核对
-/
def check_8c9a21e0286c_48 : Rule :=
  ⟨"工会工作人员不履行维护职工合法权益职责的，职工有权向上级工会提出申诉，上级工会应当", "处理", .timely, none⟩
theorem rule_8c9a21e0286c_48 (e : Evidence) :
    review check_8c9a21e0286c_48 e = .met ↔ fulfilled check_8c9a21e0286c_48 e :=
  met_iff check_8c9a21e0286c_48 e
example : tests check_8c9a21e0286c_48 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四条（节选）　交通警察发现道路交通安全违法行为，应当及时纠正。
履行时间限定核对
-/
def check_f9cae2df8ec3_4 : Rule :=
  ⟨"交通警察发现道路交通安全违法行为，应当", "纠正", .timely, none⟩
theorem rule_f9cae2df8ec3_4 (e : Evidence) :
    review check_f9cae2df8ec3_4 e = .met ↔ fulfilled check_f9cae2df8ec3_4 e :=
  met_iff check_f9cae2df8ec3_4 e
example : tests check_f9cae2df8ec3_4 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
