import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第十四条（节选）　自然资源和规划主管部门应当会同文物、住房和城乡建设等主管部门，组织专家和有关部门对申报的保护对象进行论证并公示，征求公众意见，公示时间不得少于三十日。
计量要求的包含式下限
-/
def check_1729a8f7a203_14 : Rule :=
  ⟨"自然资源和规划主管部门应当会同文物、住房和城乡建设等主管部门，组织专家和有关部门对申报的保护对象进行论证并公示，征求公众意见，公示时间不得少于三十日。", "日", .lower, 30, 1⟩
theorem rule_1729a8f7a203_14 (e : Reading) :
    check check_1729a8f7a203_14 e = some true ↔ fits check_1729a8f7a203_14 e ∧ 30 * e.total ≤ e.part * 1 :=
  lower_iff check_1729a8f7a203_14 e rfl
example : tests check_1729a8f7a203_14 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
