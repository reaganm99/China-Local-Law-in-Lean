import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六十七条（节选）　省人民代表大会通过的法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当及时在省人民代表大会常务委员会公报和江苏人大网上刊载。
履行时间限定核对
-/
def check_294b2a91c307_67 : Rule :=
  ⟨"省人民代表大会通过的法规、决议、决定，发布的公告，以及法规草案的说明、审议结果报告等，应当", "在省人民代表大会常务委员会公报和江苏人大网上刊载", .timely, none⟩
theorem rule_294b2a91c307_67 (e : Evidence) :
    review check_294b2a91c307_67 e = .met ↔ fulfilled check_294b2a91c307_67 e :=
  met_iff check_294b2a91c307_67 e
example : tests check_294b2a91c307_67 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第二十九条（节选）　各单位出售或者出租住房时，在同等条件下应当优先出售或者出租给配偶是教师的职工。
履行方式限定核对
-/
def check_59e9445b233c_29 : Rule :=
  ⟨"各单位出售或者出租住房时，在同等条件下应当", "出售或者出租给配偶是教师的职工", .priority, none⟩
theorem rule_59e9445b233c_29 (e : Evidence) :
    review check_59e9445b233c_29 e = .met ↔ fulfilled check_59e9445b233c_29 e :=
  met_iff check_59e9445b233c_29 e
example : tests check_59e9445b233c_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第三十五条（节选）　对实施抢险救灾、救护和执行紧急公务的车辆，收费站应当优先放行。
履行方式限定核对
-/
def check_1fe930c4113d_35 : Rule :=
  ⟨"对实施抢险救灾、救护和执行紧急公务的车辆，收费站应当", "放行", .priority, none⟩
theorem rule_1fe930c4113d_35 (e : Evidence) :
    review check_1fe930c4113d_35 e = .met ↔ fulfilled check_1fe930c4113d_35 e :=
  met_iff check_1fe930c4113d_35 e
example : tests check_1fe930c4113d_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第八条（节选）　对于侵犯自己合法权益的行为，未成年人有权提出检举、控告和申诉，有关国家机关应当及时依法处理。
履行时间限定核对
-/
def check_46d6ebc11c89_8 : Rule :=
  ⟨"对于侵犯自己合法权益的行为，未成年人有权提出检举、控告和申诉，有关国家机关应当", "依法处理", .timely, none⟩
theorem rule_46d6ebc11c89_8 (e : Evidence) :
    review check_46d6ebc11c89_8 e = .met ↔ fulfilled check_46d6ebc11c89_8 e :=
  met_iff check_46d6ebc11c89_8 e
example : tests check_46d6ebc11c89_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第三十二条（节选）　海洋功能区划确定用于渔业养殖的海域在同等条件下应当优先安排当地专业渔业生产者。
履行方式限定核对
-/
def check_4a1e892b9c1c_32 : Rule :=
  ⟨"海洋功能区划确定用于渔业养殖的海域在同等条件下应当", "安排当地专业渔业生产者", .priority, none⟩
theorem rule_4a1e892b9c1c_32 (e : Evidence) :
    review check_4a1e892b9c1c_32 e = .met ↔ fulfilled check_4a1e892b9c1c_32 e :=
  met_iff check_4a1e892b9c1c_32 e
example : tests check_4a1e892b9c1c_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第二十一条（节选）　对弃用和报废的电力设施，电力设施的所有人、管理人应当及时拆除。
履行时间限定核对
-/
def check_f19cabe5c762_21 : Rule :=
  ⟨"对弃用和报废的电力设施，电力设施的所有人、管理人应当", "拆除", .timely, none⟩
theorem rule_f19cabe5c762_21 (e : Evidence) :
    review check_f19cabe5c762_21 e = .met ↔ fulfilled check_f19cabe5c762_21 e :=
  met_iff check_f19cabe5c762_21 e
example : tests check_f19cabe5c762_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十七条（节选）　新建建筑的景观用水、绿化用水、道路冲洗用水应当优先采用雨水、再生水等非传统水源。
履行方式限定核对
-/
def check_8714c60de370_37 : Rule :=
  ⟨"新建建筑的景观用水、绿化用水、道路冲洗用水应当", "采用雨水、再生水等非传统水源", .priority, none⟩
theorem rule_8714c60de370_37 (e : Evidence) :
    review check_8714c60de370_37 e = .met ↔ fulfilled check_8714c60de370_37 e :=
  met_iff check_8714c60de370_37 e
example : tests check_8714c60de370_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十九条（节选）　城市道路、地面停车场等应当优先使用透水性再生建筑材料。
履行方式限定核对
-/
def check_8714c60de370_39 : Rule :=
  ⟨"城市道路、地面停车场等应当", "使用透水性再生建筑材料", .priority, none⟩
theorem rule_8714c60de370_39 (e : Evidence) :
    review check_8714c60de370_39 e = .met ↔ fulfilled check_8714c60de370_39 e :=
  met_iff check_8714c60de370_39 e
example : tests check_8714c60de370_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十二条（节选）　行政协议在履行过程中，因国家政策发生重大调整或者出现严重损害国家利益、社会公共利益的情形，行政机关有权变更或者解除协议，但应当及时告知当事人并书面说明理由。
履行时间限定核对
-/
def check_9058c6e11002_122 : Rule :=
  ⟨"行政协议在履行过程中，因国家政策发生重大调整或者出现严重损害国家利益、社会公共利益的情形，行政机关有权变更或者解除协议，但应当", "告知当事人并书面说明理由", .timely, none⟩
theorem rule_9058c6e11002_122 (e : Evidence) :
    review check_9058c6e11002_122 e = .met ↔ fulfilled check_9058c6e11002_122 e :=
  met_iff check_9058c6e11002_122 e
example : tests check_9058c6e11002_122 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
