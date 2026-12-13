import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第三条（节选）　本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列物质资源和非物质资源：（一）不可移动红色物质资源，包括重要旧址、遗址、代表性建筑、纪念设施或者场所，以及其他重要的不可移动红色物质资源；（二）可移动红色物质资源，包括重要档案、文献、手稿、实物、声像资料，以及其他代表性可移动红色物质资源；（三）红色非物质资源，包括英雄模范人物和集体的形象、事迹，人民群众支前故事，以及具有重要影响的文艺作品、口述记忆、红色地名等。
连续编号分项核对·列举事项的分项归属
-/
def check_797cf8e6ff6f_3 : Rule :=
  ⟨"本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列物质资源和非物质资源：", .candidate, ["不可移动红色物质资源，包括重要旧址、遗址、代表性建筑、纪念设施或者场所，以及其他重要的不可移动红色物质资源", "可移动红色物质资源，包括重要档案、文献、手稿、实物、声像资料，以及其他代表性可移动红色物质资源", "红色非物质资源，包括英雄模范人物和集体的形象、事迹，人民群众支前故事，以及具有重要影响的文艺作品、口述记忆、红色地名等"]⟩
theorem rule_797cf8e6ff6f_3 (e : Evidence) :
    confirmed check_797cf8e6ff6f_3 e = true ↔ e.sameCase = true ∧ e.common check_797cf8e6ff6f_3.head = .yes ∧
      (∃ s ∈ check_797cf8e6ff6f_3.items, matched check_797cf8e6ff6f_3 e s = true) ∧
      (requiresAll check_797cf8e6ff6f_3.mode = true → ∀ s ∈ check_797cf8e6ff6f_3.items, accounted check_797cf8e6ff6f_3 e s = true) :=
  confirmed_iff check_797cf8e6ff6f_3 e
set_option maxRecDepth 4096 in
example : tests check_797cf8e6ff6f_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
