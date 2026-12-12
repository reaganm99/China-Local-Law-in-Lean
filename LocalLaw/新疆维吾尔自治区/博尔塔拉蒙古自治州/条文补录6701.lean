import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第三条（节选）　文明行为促进工作应当遵循党委领导、政府主导、社会共建、全民参与、统筹推进、奖惩结合的原则，
同一记录办理事项核对
-/
def check_2c428dda46f2_3 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "党委领导、政府主导、社会共建、全民参与、统筹推进、奖惩结合的原则"⟩
theorem rule_2c428dda46f2_3 (e : Evidence) :
    review check_2c428dda46f2_3 e = .matched ↔ backed check_2c428dda46f2_3 e :=
  matched_iff check_2c428dda46f2_3 e
example : tests check_2c428dda46f2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
