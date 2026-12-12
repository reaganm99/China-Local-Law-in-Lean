import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十一条（节选）　公民应当遵循文明礼仪、维护公共秩序，
同一记录办理事项核对
-/
def check_e4ea37d0610d_11 : Rule :=
  ⟨"公民应当", false, .actFollow, "文明礼仪、维护公共秩序"⟩
theorem rule_e4ea37d0610d_11 (e : Evidence) :
    review check_e4ea37d0610d_11 e = .matched ↔ backed check_e4ea37d0610d_11 e :=
  matched_iff check_e4ea37d0610d_11 e
example : tests check_e4ea37d0610d_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
