import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第六条（节选）　（二）在从业人员中有清真饮食习惯的少数民族成员不得少于20％。
比例要求的包含式下限
-/
def check_fb00f18dead6_6 : Rule :=
  ⟨"（二）在从业人员中有清真饮食习惯的少数民族成员不得少于20％。", "比例", .lower, 20, 100⟩
theorem rule_fb00f18dead6_6 (e : Reading) :
    check check_fb00f18dead6_6 e = some true ↔ fits check_fb00f18dead6_6 e ∧ 20 * e.total ≤ e.part * 100 :=
  lower_iff check_fb00f18dead6_6 e rfl
example : tests check_fb00f18dead6_6 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
