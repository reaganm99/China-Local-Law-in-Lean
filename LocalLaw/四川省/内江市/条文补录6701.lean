import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第六十四条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_0ce8f41ab7e1_64 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_0ce8f41ab7e1_64 (e : Evidence) :
    review check_0ce8f41ab7e1_64 e = .matched ↔ backed check_0ce8f41ab7e1_64 e :=
  matched_iff check_0ce8f41ab7e1_64 e
example : tests check_0ce8f41ab7e1_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第十二条（节选）　建设工程项目配套的市政设施和绿地应当编制专项设计，
同一记录办理事项核对
-/
def check_01d02694f337_12 : Rule :=
  ⟨"建设工程项目配套的市政设施和绿地应当", false, .actPrepare, "专项设计"⟩
theorem rule_01d02694f337_12 (e : Evidence) :
    review check_01d02694f337_12 e = .matched ↔ backed check_01d02694f337_12 e :=
  matched_iff check_01d02694f337_12 e
example : tests check_01d02694f337_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第二十四条（节选）　市、县（市、区）城市管理行政主管部门应当组织对生活垃圾进行清扫、收集、运输和处理，
同一记录办理事项核对
-/
def check_d0bb90d4f38e_24 : Rule :=
  ⟨"市、县（市、区）城市管理行政主管部门应当", false, .actOrganize, "对生活垃圾进行清扫、收集、运输和处理"⟩
theorem rule_d0bb90d4f38e_24 (e : Evidence) :
    review check_d0bb90d4f38e_24 e = .matched ↔ backed check_d0bb90d4f38e_24 e :=
  matched_iff check_d0bb90d4f38e_24 e
example : tests check_d0bb90d4f38e_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
