import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十八条（节选）　临时占用草原的期限不得超过二年，占用期满，用地单位应当到原批准机关办理注销登记。
计量要求的包含式上限
-/
def check_d4ff5d87c899_38 : Rule :=
  ⟨"临时占用草原的期限不得超过二年，占用期满，用地单位应当到原批准机关办理注销登记。", "年", .upper, 2, 1⟩
theorem rule_d4ff5d87c899_38 (e : Reading) :
    check check_d4ff5d87c899_38 e = some true ↔ fits check_d4ff5d87c899_38 e ∧ e.part * 1 ≤ 2 * e.total :=
  upper_iff check_d4ff5d87c899_38 e rfl
example : tests check_d4ff5d87c899_38 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
