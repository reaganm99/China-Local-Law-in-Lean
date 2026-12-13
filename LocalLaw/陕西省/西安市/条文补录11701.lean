import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十四条（节选）　设立监事会的有限责任公司和股份有限公司，监事会成员中应当有职工监事，公司监事会中职工监事比例不得低于三分之一。
比例要求的包含式下限
-/
def check_fbb1087d55a0_44 : Rule :=
  ⟨"设立监事会的有限责任公司和股份有限公司，监事会成员中应当有职工监事，公司监事会中职工监事比例不得低于三分之一。", "比例", .lower, 1, 3⟩
theorem rule_fbb1087d55a0_44 (e : Reading) :
    check check_fbb1087d55a0_44 e = some true ↔ fits check_fbb1087d55a0_44 e ∧ 1 * e.total ≤ e.part * 3 :=
  lower_iff check_fbb1087d55a0_44 e rfl
example : tests check_fbb1087d55a0_44 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
