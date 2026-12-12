import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第二十二条（节选）　市环境保护管理部门应当定期对风景区环境质量进行监测，
履行时间限定核对
-/
def check_df2e58e35d50_22 : Rule :=
  ⟨"市环境保护管理部门应当", "对风景区环境质量进行监测", .periodic, none⟩
theorem rule_df2e58e35d50_22 (e : Evidence) :
    review check_df2e58e35d50_22 e = .met ↔ fulfilled check_df2e58e35d50_22 e :=
  met_iff check_df2e58e35d50_22 e
example : tests check_df2e58e35d50_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第六十六条（节选）　市人民代表大会通过的决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和南京人大网上刊载。
履行时间限定核对
-/
def check_7790d977aa8b_66 : Rule :=
  ⟨"市人民代表大会通过的决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当", "在市人民代表大会常务委员会公报和南京人大网上刊载", .timely, none⟩
theorem rule_7790d977aa8b_66 (e : Evidence) :
    review check_7790d977aa8b_66 e = .met ↔ fulfilled check_7790d977aa8b_66 e :=
  met_iff check_7790d977aa8b_66 e
example : tests check_7790d977aa8b_66 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第二十四条（节选）　法人、其他组织和个人查阅各级综合档案馆保管的已公开现行文件，综合档案馆应当无偿提供。
履行方式限定核对
-/
def check_9e9aaedc9ae2_24 : Rule :=
  ⟨"法人、其他组织和个人查阅各级综合档案馆保管的已公开现行文件，综合档案馆应当", "提供", .free, none⟩
theorem rule_9e9aaedc9ae2_24 (e : Evidence) :
    review check_9e9aaedc9ae2_24 e = .met ↔ fulfilled check_9e9aaedc9ae2_24 e :=
  met_iff check_9e9aaedc9ae2_24 e
example : tests check_9e9aaedc9ae2_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十一条（节选）　建设、设计、施工单位应当优先采用经推广的民用建筑节能技术和产品，
履行方式限定核对
-/
def check_4ac63fd6c002_11 : Rule :=
  ⟨"建设、设计、施工单位应当", "采用经推广的民用建筑节能技术和产品", .priority, none⟩
theorem rule_4ac63fd6c002_11 (e : Evidence) :
    review check_4ac63fd6c002_11 e = .met ↔ fulfilled check_4ac63fd6c002_11 e :=
  met_iff check_4ac63fd6c002_11 e
example : tests check_4ac63fd6c002_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十五条（节选）　台湾同胞投资企业生产经营所需的原材料、水、电、运输条件和通讯设施应当优先安排。
履行方式限定核对
-/
def check_d2c817345546_25 : Rule :=
  ⟨"台湾同胞投资企业生产经营所需的原材料、水、电、运输条件和通讯设施应当", "安排", .priority, none⟩
theorem rule_d2c817345546_25 (e : Evidence) :
    review check_d2c817345546_25 e = .met ↔ fulfilled check_d2c817345546_25 e :=
  met_iff check_d2c817345546_25 e
example : tests check_d2c817345546_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
