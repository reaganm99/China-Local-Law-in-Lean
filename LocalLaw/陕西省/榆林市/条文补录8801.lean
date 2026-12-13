import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十七条（节选）　饮用水水源保护区所在的县（市、区）人民政府应当在保护区的边界设立饮用水水源保护区界桩（标），并在保护区周边的显著位置设立警示标志、宣传标牌和责任公示牌，
明示并列义务同案核对
-/
def check_4454751c6179_47 : Rule :=
  ⟨"饮用水水源保护区所在的县（市、区）人民政府应当", "在保护区的边界设立饮用水水源保护区界桩（标）", "在保护区周边的显著位置设立警示标志、宣传标牌和责任公示牌"⟩
theorem rule_4454751c6179_47 (e : Evidence) :
    review check_4454751c6179_47 e = .both ↔ e.scope = .yes ∧ e.record check_4454751c6179_47.first = .yes ∧
    e.record check_4454751c6179_47.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_4454751c6179_47 e
example : tests check_4454751c6179_47 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
