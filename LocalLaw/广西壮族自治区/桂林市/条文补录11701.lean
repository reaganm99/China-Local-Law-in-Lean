import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第二十条（节选）　延期时间不得超过一年。
计量要求的包含式上限
-/
def check_745aa61d92a0_20 : Rule :=
  ⟨"延期时间不得超过一年。", "年", .upper, 1, 1⟩
theorem rule_745aa61d92a0_20 (e : Reading) :
    check check_745aa61d92a0_20 e = some true ↔ fits check_745aa61d92a0_20 e ∧ e.part * 1 ≤ 1 * e.total :=
  upper_iff check_745aa61d92a0_20 e rfl
example : tests check_745aa61d92a0_20 =
    [some true, some true, some false, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
