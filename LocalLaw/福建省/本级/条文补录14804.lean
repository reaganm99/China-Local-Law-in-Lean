import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第八条（节选）　农业机械旧机交易，出让方应当出具所有权等有效证明。
同一记录办理事项核对
-/
def check_258f51bbffcd_8 : Rule :=
  ⟨"农业机械旧机交易，出让方应当", false, .actProvide, "所有权等有效证明"⟩
theorem rule_258f51bbffcd_8 (e : Evidence) :
    review check_258f51bbffcd_8 e = .matched ↔ backed check_258f51bbffcd_8 e :=
  matched_iff check_258f51bbffcd_8 e
example : tests check_258f51bbffcd_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
