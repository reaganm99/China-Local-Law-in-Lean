import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第十三条（节选）　安装机械式立体停车设备应当遵守特种设备安全等有关法律、法规的规定，
同一记录办理事项核对
-/
def check_d8bfaac483b1_13 : Rule :=
  ⟨"安装机械式立体停车设备应当", false, .actObserve, "特种设备安全等有关法律、法规的规定"⟩
theorem rule_d8bfaac483b1_13 (e : Evidence) :
    review check_d8bfaac483b1_13 e = .matched ↔ backed check_d8bfaac483b1_13 e :=
  matched_iff check_d8bfaac483b1_13 e
example : tests check_d8bfaac483b1_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第十九条（节选）　政府投资建设的公共停车场，应当采取公开招标、拍卖等公平竞争方式选择经营者进行经营管理，
同一记录办理事项核对
-/
def check_d8bfaac483b1_19 : Rule :=
  ⟨"政府投资建设的公共停车场，应当", false, .actTake, "公开招标、拍卖等公平竞争方式选择经营者进行经营管理"⟩
theorem rule_d8bfaac483b1_19 (e : Evidence) :
    review check_d8bfaac483b1_19 e = .matched ↔ backed check_d8bfaac483b1_19 e :=
  matched_iff check_d8bfaac483b1_19 e
example : tests check_d8bfaac483b1_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_0201aaa4c06d_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_0201aaa4c06d_3 (e : Evidence) :
    review check_0201aaa4c06d_3 e = .matched ↔ backed check_0201aaa4c06d_3 e :=
  matched_iff check_0201aaa4c06d_3 e
example : tests check_0201aaa4c06d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第九条（节选）　市人民政府应当建立联动会商机制，
同一记录办理事项核对
-/
def check_1f6e60c8bd0c_9 : Rule :=
  ⟨"市人民政府应当", false, .actBuild, "联动会商机制"⟩
theorem rule_1f6e60c8bd0c_9 (e : Evidence) :
    review check_1f6e60c8bd0c_9 e = .matched ↔ backed check_1f6e60c8bd0c_9 e :=
  matched_iff check_1f6e60c8bd0c_9 e
example : tests check_1f6e60c8bd0c_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第十七条（节选）　编制立法规划和年度立法计划，应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_a34a827487c2_17 : Rule :=
  ⟨"编制立法规划和年度立法计划，应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_a34a827487c2_17 (e : Evidence) :
    review check_a34a827487c2_17 e = .matched ↔ backed check_a34a827487c2_17 e :=
  matched_iff check_a34a827487c2_17 e
example : tests check_a34a827487c2_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十六条（节选）　市、县（市、区）人民政府文化和旅游主管部门对丧失传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，应当组织开展调查，
同一记录办理事项核对
-/
def check_7c6bd195432b_16 : Rule :=
  ⟨"市、县（市、区）人民政府文化和旅游主管部门对丧失传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，应当", false, .actOrganizeWork, "调查"⟩
theorem rule_7c6bd195432b_16 (e : Evidence) :
    review check_7c6bd195432b_16 e = .matched ↔ backed check_7c6bd195432b_16 e :=
  matched_iff check_7c6bd195432b_16 e
example : tests check_7c6bd195432b_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
