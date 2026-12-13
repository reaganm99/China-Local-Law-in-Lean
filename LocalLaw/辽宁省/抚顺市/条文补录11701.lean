import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二十六条（节选）　公墓每墓穴占地面积不得超过1平方米。
计量要求的包含式上限
-/
def check_7540a8dd8169_26 : Rule :=
  ⟨"公墓每墓穴占地面积不得超过1平方米。", "平方米", .upper, 1, 1⟩
theorem rule_7540a8dd8169_26 (e : Reading) :
    check check_7540a8dd8169_26 e = some true ↔ fits check_7540a8dd8169_26 e ∧ e.part * 1 ≤ 1 * e.total :=
  upper_iff check_7540a8dd8169_26 e rfl
example : tests check_7540a8dd8169_26 =
    [some true, some true, some false, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
