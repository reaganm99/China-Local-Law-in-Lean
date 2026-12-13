import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第十二条（节选）　具备下列条件之一的，应当召开首次业主大会会议：（一）交付使用的物业专有部分建筑物面积达到建筑物总面积百分之五十以上的；（二）交付使用的物业专有部分建筑物面积达到建筑物总面积百分之三十以上，且首期交付的物业专有部分交付使用时间满两年的；（三）交付使用的户数达到总户数百分之五十以上的。
择一事由的触发
-/
def check_e39cb1f0f207_12 : Rule :=
  ⟨"具备下列条件之一的，应当召开首次业主大会会议：", .reason, ["交付使用的物业专有部分建筑物面积达到建筑物总面积百分之五十以上的", "交付使用的物业专有部分建筑物面积达到建筑物总面积百分之三十以上，且首期交付的物业专有部分交付使用时间满两年的", "交付使用的户数达到总户数百分之五十以上的"]⟩
theorem rule_e39cb1f0f207_12 (e : Evidence) :
    confirmed check_e39cb1f0f207_12 e = true ↔ e.sameCase = true ∧ e.common check_e39cb1f0f207_12.head = .yes ∧
      (∃ s ∈ check_e39cb1f0f207_12.items, matched check_e39cb1f0f207_12 e s = true) ∧
      (requiresAll check_e39cb1f0f207_12.mode = true → ∀ s ∈ check_e39cb1f0f207_12.items, accounted check_e39cb1f0f207_12 e s = true) :=
  confirmed_iff check_e39cb1f0f207_12 e
set_option maxRecDepth 4096 in
example : tests check_e39cb1f0f207_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
