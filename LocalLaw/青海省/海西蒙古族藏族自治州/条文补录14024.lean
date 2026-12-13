import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十四条（节选）　城镇管理执法人员在开展执法活动时应当统一着装，主动出示行政执法证件,不得少于两人。
计量要求的包含式下限
-/
def check_0a398d4df8c8_44 : Rule :=
  ⟨"城镇管理执法人员在开展执法活动时应当统一着装，主动出示行政执法证件,不得少于两人。", "人", .lower, 2, 1⟩
theorem rule_0a398d4df8c8_44 (e : Reading) :
    check check_0a398d4df8c8_44 e = some true ↔ fits check_0a398d4df8c8_44 e ∧ 2 * e.total ≤ e.part * 1 :=
  lower_iff check_0a398d4df8c8_44 e rfl
example : tests check_0a398d4df8c8_44 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
