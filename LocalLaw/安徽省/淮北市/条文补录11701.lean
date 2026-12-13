import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第五条（节选）　城乡规划委员会由本级人民政府及其相关职能部门代表、专家和公众代表组成，其中专家和公众代表比例不低于四分之一。
比例要求的包含式下限
-/
def check_8f1c9dab5d9a_5 : Rule :=
  ⟨"城乡规划委员会由本级人民政府及其相关职能部门代表、专家和公众代表组成，其中专家和公众代表比例不低于四分之一。", "比例", .lower, 1, 4⟩
theorem rule_8f1c9dab5d9a_5 (e : Reading) :
    check check_8f1c9dab5d9a_5 e = some true ↔ fits check_8f1c9dab5d9a_5 e ∧ 1 * e.total ≤ e.part * 4 :=
  lower_iff check_8f1c9dab5d9a_5 e rfl
example : tests check_8f1c9dab5d9a_5 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
