import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二十一条（节选）　失业保险金领取期限最长不得超过24个月。
计量要求的包含式上限
-/
def check_de1a15ab58c6_21 : Rule :=
  ⟨"失业保险金领取期限最长不得超过24个月。", "个月", .upper, 24, 1⟩
theorem rule_de1a15ab58c6_21 (e : Reading) :
    check check_de1a15ab58c6_21 e = some true ↔ fits check_de1a15ab58c6_21 e ∧ e.part * 1 ≤ 24 * e.total :=
  upper_iff check_de1a15ab58c6_21 e rfl
example : tests check_de1a15ab58c6_21 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
