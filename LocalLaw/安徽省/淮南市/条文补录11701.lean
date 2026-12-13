import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第十八条（节选）　财政性学前教育经费在同级财政性教育经费中应当占有合理比例，其中县（区）财政性学前教育经费占同级财政性教育经费的比例不得低于5%。
比例要求的包含式下限
-/
def check_ce006ee71984_18 : Rule :=
  ⟨"财政性学前教育经费在同级财政性教育经费中应当占有合理比例，其中县（区）财政性学前教育经费占同级财政性教育经费的比例不得低于5%。", "比例", .lower, 5, 100⟩
theorem rule_ce006ee71984_18 (e : Reading) :
    check check_ce006ee71984_18 e = some true ↔ fits check_ce006ee71984_18 e ∧ 5 * e.total ≤ e.part * 100 :=
  lower_iff check_ce006ee71984_18 e rfl
example : tests check_ce006ee71984_18 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
