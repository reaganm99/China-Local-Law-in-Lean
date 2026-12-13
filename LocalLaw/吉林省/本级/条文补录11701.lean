import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第十七条（节选）　其中，业主委员会办公用房建筑面积不得少于二十平方米。
计量要求的包含式下限
-/
def check_98bb4f2a7df6_17 : Rule :=
  ⟨"其中，业主委员会办公用房建筑面积不得少于二十平方米。", "平方米", .lower, 20, 1⟩
theorem rule_98bb4f2a7df6_17 (e : Reading) :
    check check_98bb4f2a7df6_17 e = some true ↔ fits check_98bb4f2a7df6_17 e ∧ 20 * e.total ≤ e.part * 1 :=
  lower_iff check_98bb4f2a7df6_17 e rfl
example : tests check_98bb4f2a7df6_17 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
