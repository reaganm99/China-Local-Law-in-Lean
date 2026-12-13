import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第三十八条（节选）　参与征求意见的十八周岁以上的本村村民应当过半数，或者本村村民代表不得少于三分之二。
比例要求的包含式下限
-/
def check_655de84c6799_38 : Rule :=
  ⟨"参与征求意见的十八周岁以上的本村村民应当过半数，或者本村村民代表不得少于三分之二。", "比例", .lower, 2, 3⟩
theorem rule_655de84c6799_38 (e : Reading) :
    check check_655de84c6799_38 e = some true ↔ fits check_655de84c6799_38 e ∧ 2 * e.total ≤ e.part * 3 :=
  lower_iff check_655de84c6799_38 e rfl
example : tests check_655de84c6799_38 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
