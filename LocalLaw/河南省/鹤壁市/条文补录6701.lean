import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第四条（节选）　传统村落保护应当遵循政府引导、村民自主，
同一记录办理事项核对
-/
def check_dae0d98ef92d_4 : Rule :=
  ⟨"传统村落保护应当", false, .actFollow, "政府引导、村民自主"⟩
theorem rule_dae0d98ef92d_4 (e : Evidence) :
    review check_dae0d98ef92d_4 e = .matched ↔ backed check_dae0d98ef92d_4 e :=
  matched_iff check_dae0d98ef92d_4 e
example : tests check_dae0d98ef92d_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
