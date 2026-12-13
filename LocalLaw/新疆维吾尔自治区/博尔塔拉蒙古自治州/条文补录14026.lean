import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十四条（节选）　常务委员会组成人员以及列席会议的人员在常务委员会全体会议、联组会议上的发言，不超过十分钟。
计量要求的包含式上限
-/
def check_f49b044c4245_44 : Rule :=
  ⟨"常务委员会组成人员以及列席会议的人员在常务委员会全体会议、联组会议上的发言，不超过十分钟。", "分钟", .upper, 10, 1⟩
theorem rule_f49b044c4245_44 (e : Reading) :
    check check_f49b044c4245_44 e = some true ↔ fits check_f49b044c4245_44 e ∧ e.part * 1 ≤ 10 * e.total :=
  upper_iff check_f49b044c4245_44 e rfl
example : tests check_f49b044c4245_44 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
