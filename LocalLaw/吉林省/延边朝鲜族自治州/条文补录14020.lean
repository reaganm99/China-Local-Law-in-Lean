import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第四十条（节选）　上报时间不得超过2小时。
计量要求的包含式上限
-/
def check_485532ed9ccc_40 : Rule :=
  ⟨"上报时间不得超过2小时。", "小时", .upper, 2, 1⟩
theorem rule_485532ed9ccc_40 (e : Reading) :
    check check_485532ed9ccc_40 e = some true ↔ fits check_485532ed9ccc_40 e ∧ e.part * 1 ≤ 2 * e.total :=
  upper_iff check_485532ed9ccc_40 e rfl
example : tests check_485532ed9ccc_40 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
