import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二十四条（节选）　以后累计缴费时间每增加一年，领取期限增加一个月，最长不超过二十四个月。
计量要求的包含式上限
-/
def check_e06597f54209_24 : Rule :=
  ⟨"以后累计缴费时间每增加一年，领取期限增加一个月，最长不超过二十四个月。", "个月", .upper, 24, 1⟩
theorem rule_e06597f54209_24 (e : Reading) :
    check check_e06597f54209_24 e = some true ↔ fits check_e06597f54209_24 e ∧ e.part * 1 ≤ 24 * e.total :=
  upper_iff check_e06597f54209_24 e rfl
example : tests check_e06597f54209_24 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
