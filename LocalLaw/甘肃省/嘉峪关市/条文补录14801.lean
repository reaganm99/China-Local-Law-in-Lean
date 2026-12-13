import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第二十四条（节选）　禁止犬只进入的，应当设置明显的禁入标识。
同一记录办理事项核对
-/
def check_16ad97ea7912_24 : Rule :=
  ⟨"禁止犬只进入的，应当", false, .actSetUp, "明显的禁入标识"⟩
theorem rule_16ad97ea7912_24 (e : Evidence) :
    review check_16ad97ea7912_24 e = .matched ↔ backed check_16ad97ea7912_24 e :=
  matched_iff check_16ad97ea7912_24 e
example : tests check_16ad97ea7912_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
