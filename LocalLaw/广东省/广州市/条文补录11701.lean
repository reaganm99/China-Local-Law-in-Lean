import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第三十八条（节选）　申请砍伐树木的，绿化行政主管部门应当组织专业机构鉴定、组织专家论证，并向社会公示，听取公众的意见，公示时间不得少于十五日。
计量要求的包含式下限
-/
def check_68e198947cb1_38 : Rule :=
  ⟨"申请砍伐树木的，绿化行政主管部门应当组织专业机构鉴定、组织专家论证，并向社会公示，听取公众的意见，公示时间不得少于十五日。", "日", .lower, 15, 1⟩
theorem rule_68e198947cb1_38 (e : Reading) :
    check check_68e198947cb1_38 e = some true ↔ fits check_68e198947cb1_38 e ∧ 15 * e.total ≤ e.part * 1 :=
  lower_iff check_68e198947cb1_38 e rfl
example : tests check_68e198947cb1_38 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
