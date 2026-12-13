import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十六条（节选）　承建信息工程建设项目的单位，应当对工程质量承担保修责任，保修期自工程竣工验收合格之日起不得少于两年。
计量要求的包含式下限
-/
def check_1ac8ba9c4060_16 : Rule :=
  ⟨"承建信息工程建设项目的单位，应当对工程质量承担保修责任，保修期自工程竣工验收合格之日起不得少于两年。", "年", .lower, 2, 1⟩
theorem rule_1ac8ba9c4060_16 (e : Reading) :
    check check_1ac8ba9c4060_16 e = some true ↔ fits check_1ac8ba9c4060_16 e ∧ 2 * e.total ≤ e.part * 1 :=
  lower_iff check_1ac8ba9c4060_16 e rfl
example : tests check_1ac8ba9c4060_16 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第四十一条（节选）　（三）边境地带是指紧靠国（边）界线两千米以内的区域，但距国（边）界线最近处不得少于二十米。
计量要求的包含式下限
-/
def check_a83d2f297a4a_41 : Rule :=
  ⟨"（三）边境地带是指紧靠国（边）界线两千米以内的区域，但距国（边）界线最近处不得少于二十米。", "米", .lower, 20, 1⟩
theorem rule_a83d2f297a4a_41 (e : Reading) :
    check check_a83d2f297a4a_41 e = some true ↔ fits check_a83d2f297a4a_41 e ∧ 20 * e.total ≤ e.part * 1 :=
  lower_iff check_a83d2f297a4a_41 e rfl
example : tests check_a83d2f297a4a_41 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
