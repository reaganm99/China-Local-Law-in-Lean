import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第五十六条（节选）　备案审查机关应当建立备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_236d998a8ac7_56 : Rule :=
  ⟨"备案审查机关应当", false, .actBuild, "备案审查衔接联动机制"⟩
theorem rule_236d998a8ac7_56 (e : Evidence) :
    review check_236d998a8ac7_56 e = .matched ↔ backed check_236d998a8ac7_56 e :=
  matched_iff check_236d998a8ac7_56 e
example : tests check_236d998a8ac7_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
