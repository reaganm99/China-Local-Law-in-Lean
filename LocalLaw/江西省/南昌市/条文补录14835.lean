import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十一条（节选）　承办单位应当在接到代表的建议、批评和意见之日起的3个月内，至迟不得超过6个月，予以答复。
计量要求的包含式上限
-/
def check_04048ecbfdd0_31 : Rule :=
  ⟨"承办单位应当在接到代表的建议、批评和意见之日起的3个月内，至迟不得超过6个月，予以答复。", "个月", .upper, 6, 1⟩
theorem rule_04048ecbfdd0_31 (e : Reading) :
    check check_04048ecbfdd0_31 e = some true ↔ fits check_04048ecbfdd0_31 e ∧ e.part * 1 ≤ 6 * e.total :=
  upper_iff check_04048ecbfdd0_31 e rfl
example : tests check_04048ecbfdd0_31 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
