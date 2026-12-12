import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二十一条（节选）　自治区人民政府应当建立水资源、水环境承载能力监测预警机制，
同一记录办理事项核对
-/
def check_3d2ad24e5d8b_21 : Rule :=
  ⟨"自治区人民政府应当", false, .actBuild, "水资源、水环境承载能力监测预警机制"⟩
theorem rule_3d2ad24e5d8b_21 (e : Evidence) :
    review check_3d2ad24e5d8b_21 e = .matched ↔ backed check_3d2ad24e5d8b_21 e :=
  matched_iff check_3d2ad24e5d8b_21 e
example : tests check_3d2ad24e5d8b_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第五十条（节选）　各级人民政府应当落实河湖长制、林长制、田长制，
同一记录办理事项核对
-/
def check_d8d4949f1a9a_50 : Rule :=
  ⟨"各级人民政府应当", false, .actImplement, "河湖长制、林长制、田长制"⟩
theorem rule_d8d4949f1a9a_50 (e : Evidence) :
    review check_d8d4949f1a9a_50 e = .matched ↔ backed check_d8d4949f1a9a_50 e :=
  matched_iff check_d8d4949f1a9a_50 e
example : tests check_d8d4949f1a9a_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十六条（节选）　编制立法规划和立法计划，应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_0c4bde179be1_16 : Rule :=
  ⟨"编制立法规划和立法计划，应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_0c4bde179be1_16 (e : Evidence) :
    review check_0c4bde179be1_16 e = .matched ↔ backed check_0c4bde179be1_16 e :=
  matched_iff check_0c4bde179be1_16 e
example : tests check_0c4bde179be1_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第三十八条（节选）　法制委员会或者有关专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_0c4bde179be1_38 : Rule :=
  ⟨"法制委员会或者有关专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_0c4bde179be1_38 (e : Evidence) :
    review check_0c4bde179be1_38 e = .matched ↔ backed check_0c4bde179be1_38 e :=
  matched_iff check_0c4bde179be1_38 e
example : tests check_0c4bde179be1_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第十九条（节选）　提供食品仓储和运输服务的经营者应当建立食品安全管理制度，
同一记录办理事项核对
-/
def check_17b6ffb4d880_19 : Rule :=
  ⟨"提供食品仓储和运输服务的经营者应当", false, .actBuild, "食品安全管理制度"⟩
theorem rule_17b6ffb4d880_19 (e : Evidence) :
    review check_17b6ffb4d880_19 e = .matched ↔ backed check_17b6ffb4d880_19 e :=
  matched_iff check_17b6ffb4d880_19 e
example : tests check_17b6ffb4d880_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
