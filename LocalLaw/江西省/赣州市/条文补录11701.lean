import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第十五条（节选）　实行政府定价或者政府指导价的停车场和道路临时停车泊位免费停车时间不低于三十分钟。
计量要求的包含式下限
-/
def check_c3134cfab60c_15 : Rule :=
  ⟨"实行政府定价或者政府指导价的停车场和道路临时停车泊位免费停车时间不低于三十分钟。", "分钟", .lower, 30, 1⟩
theorem rule_c3134cfab60c_15 (e : Reading) :
    check check_c3134cfab60c_15 e = some true ↔ fits check_c3134cfab60c_15 e ∧ 30 * e.total ≤ e.part * 1 :=
  lower_iff check_c3134cfab60c_15 e rfl
example : tests check_c3134cfab60c_15 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
