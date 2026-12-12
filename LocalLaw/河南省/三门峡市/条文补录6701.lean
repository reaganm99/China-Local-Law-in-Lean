import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第三条（节选）　传统村落保护应当遵循科学规划、保护优先、活态传承、合理利用，
同一记录办理事项核对
-/
def check_f9f1e2a64f0d_3 : Rule :=
  ⟨"传统村落保护应当", false, .actFollow, "科学规划、保护优先、活态传承、合理利用"⟩
theorem rule_f9f1e2a64f0d_3 (e : Evidence) :
    review check_f9f1e2a64f0d_3 e = .matched ↔ backed check_f9f1e2a64f0d_3 e :=
  matched_iff check_f9f1e2a64f0d_3 e
example : tests check_f9f1e2a64f0d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
