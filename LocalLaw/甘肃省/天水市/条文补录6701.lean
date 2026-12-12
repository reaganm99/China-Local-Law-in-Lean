import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第四条（节选）　大地湾遗址保护应当落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，
同一记录办理事项核对
-/
def check_a1631e0166f2_4 : Rule :=
  ⟨"大地湾遗址保护应当", false, .actImplement, "保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求"⟩
theorem rule_a1631e0166f2_4 (e : Evidence) :
    review check_a1631e0166f2_4 e = .matched ↔ backed check_a1631e0166f2_4 e :=
  matched_iff check_a1631e0166f2_4 e
example : tests check_a1631e0166f2_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
