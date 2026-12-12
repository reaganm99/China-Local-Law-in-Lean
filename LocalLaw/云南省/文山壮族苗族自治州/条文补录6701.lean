import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《文山壮族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610
原文节选
第四条（节选）　自治州人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_090687d1e266_4 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_090687d1e266_4 (e : Evidence) :
    review check_090687d1e266_4 e = .matched ↔ backed check_090687d1e266_4 e :=
  matched_iff check_090687d1e266_4 e
example : tests check_090687d1e266_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
