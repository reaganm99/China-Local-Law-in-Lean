import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三十八条（节选）　确因问题复杂需要延期的，延长期限不得超过三十日。
计量要求的包含式上限
-/
def check_fa6a11f072a8_38 : Rule :=
  ⟨"确因问题复杂需要延期的，延长期限不得超过三十日。", "日", .upper, 30, 1⟩
theorem rule_fa6a11f072a8_38 (e : Reading) :
    check check_fa6a11f072a8_38 e = some true ↔ fits check_fa6a11f072a8_38 e ∧ e.part * 1 ≤ 30 * e.total :=
  upper_iff check_fa6a11f072a8_38 e rfl
example : tests check_fa6a11f072a8_38 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
