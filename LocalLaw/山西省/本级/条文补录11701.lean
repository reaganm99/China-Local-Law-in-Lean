import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十三条（节选）　代表大会选举全国人民代表大会代表和换届选举省级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。
计量要求的包含式下限
-/
def check_0e2a86c0d302_43 : Rule :=
  ⟨"代表大会选举全国人民代表大会代表和换届选举省级国家机关领导人员时，提名、酝酿候选人的时间不得少于两天。", "天", .lower, 2, 1⟩
theorem rule_0e2a86c0d302_43 (e : Reading) :
    check check_0e2a86c0d302_43 e = some true ↔ fits check_0e2a86c0d302_43 e ∧ 2 * e.total ≤ e.part * 1 :=
  lower_iff check_0e2a86c0d302_43 e rfl
example : tests check_0e2a86c0d302_43 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
