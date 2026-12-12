import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十九条（节选）　历史文化名城保护规划应当划定保护对象的保护范围。
同一记录办理事项核对
-/
def check_5a7a2972cd09_19 : Rule :=
  ⟨"历史文化名城保护规划应当", false, .actDemarcate, "保护对象的保护范围"⟩
theorem rule_5a7a2972cd09_19 (e : Evidence) :
    review check_5a7a2972cd09_19 e = .matched ↔ backed check_5a7a2972cd09_19 e :=
  matched_iff check_5a7a2972cd09_19 e
example : tests check_5a7a2972cd09_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十七条（节选）　在供热设施保修期内，建设单位应当履行保修义务，
同一记录办理事项核对
-/
def check_61d3247671f5_27 : Rule :=
  ⟨"在供热设施保修期内，建设单位应当", false, .actFulfill, "保修义务"⟩
theorem rule_61d3247671f5_27 (e : Evidence) :
    review check_61d3247671f5_27 e = .matched ↔ backed check_61d3247671f5_27 e :=
  matched_iff check_61d3247671f5_27 e
example : tests check_61d3247671f5_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第十四条（节选）　文化娱乐、体育、餐饮等场所的经营管理者，应当采取有效措施防止噪声污染；
同一记录办理事项核对
-/
def check_7584c1216666_14 : Rule :=
  ⟨"文化娱乐、体育、餐饮等场所的经营管理者，应当", false, .actTake, "有效措施防止噪声污染"⟩
theorem rule_7584c1216666_14 (e : Evidence) :
    review check_7584c1216666_14 e = .matched ↔ backed check_7584c1216666_14 e :=
  matched_iff check_7584c1216666_14 e
example : tests check_7584c1216666_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十六条（节选）　社会信用信息的采集、归集、披露、查询等活动，应当遵循合法、正当、必要、审慎、安全、准确、及时的原则，
同一记录办理事项核对
-/
def check_a432044acb04_16 : Rule :=
  ⟨"社会信用信息的采集、归集、披露、查询等活动，应当", false, .actFollow, "合法、正当、必要、审慎、安全、准确、及时的原则"⟩
theorem rule_a432044acb04_16 (e : Evidence) :
    review check_a432044acb04_16 e = .matched ↔ backed check_a432044acb04_16 e :=
  matched_iff check_a432044acb04_16 e
example : tests check_a432044acb04_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
