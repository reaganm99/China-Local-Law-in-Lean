import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第三条（节选）　中心城区绿化应当遵循以人为本、科学规划、生态安全、经济适用、植护并重、严格管理的原则。
同一记录办理事项核对
-/
def check_e36e2f459f74_3 : Rule :=
  ⟨"中心城区绿化应当", false, .actFollow, "以人为本、科学规划、生态安全、经济适用、植护并重、严格管理的原则"⟩
theorem rule_e36e2f459f74_3 (e : Evidence) :
    review check_e36e2f459f74_3 e = .matched ↔ backed check_e36e2f459f74_3 e :=
  matched_iff check_e36e2f459f74_3 e
example : tests check_e36e2f459f74_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第十条（节选）　传统村落保护发展规划应当划定传统村落的保护范围，
同一记录办理事项核对
-/
def check_7e4f1afb9755_10 : Rule :=
  ⟨"传统村落保护发展规划应当", false, .actDemarcate, "传统村落的保护范围"⟩
theorem rule_7e4f1afb9755_10 (e : Evidence) :
    review check_7e4f1afb9755_10 e = .matched ↔ backed check_7e4f1afb9755_10 e :=
  matched_iff check_7e4f1afb9755_10 e
example : tests check_7e4f1afb9755_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第十一条（节选）　传统村落保护发展规划编制过程中应当邀请村（居）民参与，
同一记录办理事项核对
-/
def check_7e4f1afb9755_11 : Rule :=
  ⟨"传统村落保护发展规划编制过程中应当", false, .actInvite, "村（居）民参与"⟩
theorem rule_7e4f1afb9755_11 (e : Evidence) :
    review check_7e4f1afb9755_11 e = .matched ↔ backed check_7e4f1afb9755_11 e :=
  matched_iff check_7e4f1afb9755_11 e
example : tests check_7e4f1afb9755_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第十条（节选）　编制停车场专项规划应当遵循以建筑物配建停车场为主、独立建设停车场为辅、道路停车泊位为补充的原则，
同一记录办理事项核对
-/
def check_4110ab6fce75_10 : Rule :=
  ⟨"编制停车场专项规划应当", false, .actFollow, "以建筑物配建停车场为主、独立建设停车场为辅、道路停车泊位为补充的原则"⟩
theorem rule_4110ab6fce75_10 (e : Evidence) :
    review check_4110ab6fce75_10 e = .matched ↔ backed check_4110ab6fce75_10 e :=
  matched_iff check_4110ab6fce75_10 e
example : tests check_4110ab6fce75_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十条（节选）　编制立法规划和立法计划，应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_43791976b6d3_10 : Rule :=
  ⟨"编制立法规划和立法计划，应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_43791976b6d3_10 (e : Evidence) :
    review check_43791976b6d3_10 e = .matched ↔ backed check_43791976b6d3_10 e :=
  matched_iff check_43791976b6d3_10 e
example : tests check_43791976b6d3_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第十二条（节选）　对专业性较强或者有重大分歧的，应当组织协商，
同一记录办理事项核对
-/
def check_92d9d18e5196_12 : Rule :=
  ⟨"对专业性较强或者有重大分歧的，应当", false, .actOrganize, "协商"⟩
theorem rule_92d9d18e5196_12 (e : Evidence) :
    review check_92d9d18e5196_12 e = .matched ↔ backed check_92d9d18e5196_12 e :=
  matched_iff check_92d9d18e5196_12 e
example : tests check_92d9d18e5196_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
