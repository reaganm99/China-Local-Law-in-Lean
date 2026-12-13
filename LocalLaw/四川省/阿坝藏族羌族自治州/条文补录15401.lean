import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十三条（节选）　在践行绿色发展理念方面，遵守下列行为规范：（一）文明就餐，适量点餐，使用公筷公勺；（二）践行绿色文明出行生活方式，优先选择步行、骑车或者乘坐公共交通工具出行；（三）科学使用农药、肥料、农膜等农业投入品；（四）使用可循环利用的产品，减少使用一次性消费用品和过度包装产品，节约资源；（五）其他践行绿色发展理念的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_14bbec03dc81_13 : Rule :=
  ⟨"在践行绿色发展理念方面，遵守下列行为规范：", .candidate, ["文明就餐，适量点餐，使用公筷公勺", "践行绿色文明出行生活方式，优先选择步行、骑车或者乘坐公共交通工具出行", "科学使用农药、肥料、农膜等农业投入品", "使用可循环利用的产品，减少使用一次性消费用品和过度包装产品，节约资源", "其他践行绿色发展理念的行为规范"]⟩
theorem rule_14bbec03dc81_13 (e : Evidence) :
    confirmed check_14bbec03dc81_13 e = true ↔ e.sameCase = true ∧ e.common check_14bbec03dc81_13.head = .yes ∧
      (∃ s ∈ check_14bbec03dc81_13.items, matched check_14bbec03dc81_13 e s = true) ∧
      (requiresAll check_14bbec03dc81_13.mode = true → ∀ s ∈ check_14bbec03dc81_13.items, accounted check_14bbec03dc81_13 e s = true) :=
  confirmed_iff check_14bbec03dc81_13 e
set_option maxRecDepth 4096 in
example : tests check_14bbec03dc81_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
