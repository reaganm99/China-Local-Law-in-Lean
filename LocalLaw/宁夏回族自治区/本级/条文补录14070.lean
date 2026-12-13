import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第三十条（节选）　过渡期限自本规定施行之日起最长不超过三年。
计量要求的包含式上限
-/
def check_780393bb079a_30 : Rule :=
  ⟨"过渡期限自本规定施行之日起最长不超过三年。", "年", .upper, 3, 1⟩
theorem rule_780393bb079a_30 (e : Reading) :
    check check_780393bb079a_30 e = some true ↔ fits check_780393bb079a_30 e ∧ e.part * 1 ≤ 3 * e.total :=
  upper_iff check_780393bb079a_30 e rfl
example : tests check_780393bb079a_30 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
