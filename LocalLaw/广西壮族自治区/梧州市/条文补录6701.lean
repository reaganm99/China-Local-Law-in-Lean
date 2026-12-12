import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第八条（节选）　编制立法规划和立法计划应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_611093d40eb6_8 : Rule :=
  ⟨"编制立法规划和立法计划应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_611093d40eb6_8 (e : Evidence) :
    review check_611093d40eb6_8 e = .matched ↔ backed check_611093d40eb6_8 e :=
  matched_iff check_611093d40eb6_8 e
example : tests check_611093d40eb6_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第九条（节选）　对纳入名录管理的不可移动红色文化遗存，应当设置保护标志，
同一记录办理事项核对
-/
def check_63389f3fca5b_9 : Rule :=
  ⟨"对纳入名录管理的不可移动红色文化遗存，应当", false, .actSetUp, "保护标志"⟩
theorem rule_63389f3fca5b_9 (e : Evidence) :
    review check_63389f3fca5b_9 e = .matched ↔ backed check_63389f3fca5b_9 e :=
  matched_iff check_63389f3fca5b_9 e
example : tests check_63389f3fca5b_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
