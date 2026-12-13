import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第九条（节选）　职工代表中一线职工和科技人员的比例应当不低于70%。
比例要求的包含式下限
-/
def check_fcd91a0acfee_9 : Rule :=
  ⟨"职工代表中一线职工和科技人员的比例应当不低于70%。", "比例", .lower, 70, 100⟩
theorem rule_fcd91a0acfee_9 (e : Reading) :
    check check_fcd91a0acfee_9 e = some true ↔ fits check_fcd91a0acfee_9 e ∧ 70 * e.total ≤ e.part * 100 :=
  lower_iff check_fcd91a0acfee_9 e rfl
example : tests check_fcd91a0acfee_9 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
