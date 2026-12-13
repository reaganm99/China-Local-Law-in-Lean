import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第六十二条（节选）　省人民代表大会代表要求在大会全体会议上发言的，应当在会前向秘书处报名，由大会执行主席安排，发言时间不超过十分钟。
计量要求的包含式上限
-/
def check_c00bf9c04d49_62 : Rule :=
  ⟨"省人民代表大会代表要求在大会全体会议上发言的，应当在会前向秘书处报名，由大会执行主席安排，发言时间不超过十分钟。", "分钟", .upper, 10, 1⟩
theorem rule_c00bf9c04d49_62 (e : Reading) :
    check check_c00bf9c04d49_62 e = some true ↔ fits check_c00bf9c04d49_62 e ∧ e.part * 1 ≤ 10 * e.total :=
  upper_iff check_c00bf9c04d49_62 e rfl
example : tests check_c00bf9c04d49_62 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
