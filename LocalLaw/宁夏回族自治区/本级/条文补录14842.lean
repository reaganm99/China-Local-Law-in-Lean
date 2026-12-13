import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十五条（节选）　劳动合同当事人约定试用期的，试用期最长不得超过六个月，试用期自劳动关系形成之日起计算，包括在劳动合同期限内。
计量要求的包含式上限
-/
def check_99e644f36e45_15 : Rule :=
  ⟨"劳动合同当事人约定试用期的，试用期最长不得超过六个月，试用期自劳动关系形成之日起计算，包括在劳动合同期限内。", "个月", .upper, 6, 1⟩
theorem rule_99e644f36e45_15 (e : Reading) :
    check check_99e644f36e45_15 e = some true ↔ fits check_99e644f36e45_15 e ∧ e.part * 1 ≤ 6 * e.total :=
  upper_iff check_99e644f36e45_15 e rfl
example : tests check_99e644f36e45_15 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
