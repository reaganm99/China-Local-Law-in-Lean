import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第四条（节选）　市人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_ce7feb9a3e25_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_ce7feb9a3e25_4 (e : Evidence) :
    review check_ce7feb9a3e25_4 e = .matched ↔ backed check_ce7feb9a3e25_4 e :=
  matched_iff check_ce7feb9a3e25_4 e
example : tests check_ce7feb9a3e25_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第四条（节选）　生活垃圾分类管理应当遵循政府推动、全民参与、统筹规划、因地制宜、简便易行、有序推进的原则，
同一记录办理事项核对
-/
def check_8aaffd0a314c_4 : Rule :=
  ⟨"生活垃圾分类管理应当", false, .actFollow, "政府推动、全民参与、统筹规划、因地制宜、简便易行、有序推进的原则"⟩
theorem rule_8aaffd0a314c_4 (e : Evidence) :
    review check_8aaffd0a314c_4 e = .matched ↔ backed check_8aaffd0a314c_4 e :=
  matched_iff check_8aaffd0a314c_4 e
example : tests check_8aaffd0a314c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
