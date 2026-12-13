import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第八条（节选）　公民应当爱护生态环境，遵守下列行为规范：（一）不破坏花草树木和绿化设施，不在城市绿地、公园、景区等区域采摘花果；（二）不破坏野生动物栖息地，不非法捕猎、运输、贩卖、购买、加工、食用野生动物及其制品；（三）不在禁止的区域露天烧烤食品，不露天焚烧秸秆、落叶、垃圾等物质；（四）按照规定分类投放生活垃圾，不乱堆、乱倒、混投；（五）组织、参加娱乐、健身等活动，按照国家规定标准控制音响设备音量，自觉清理活动产生的废弃物，不影响他人正常工作和生活；（六）其他爱护生态环境的文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_32969c8180e7_8 : Rule :=
  ⟨"公民应当爱护生态环境，遵守下列行为规范：", .duty, ["不破坏花草树木和绿化设施，不在城市绿地、公园、景区等区域采摘花果", "不破坏野生动物栖息地，不非法捕猎、运输、贩卖、购买、加工、食用野生动物及其制品", "不在禁止的区域露天烧烤食品，不露天焚烧秸秆、落叶、垃圾等物质", "按照规定分类投放生活垃圾，不乱堆、乱倒、混投", "组织、参加娱乐、健身等活动，按照国家规定标准控制音响设备音量，自觉清理活动产生的废弃物，不影响他人正常工作和生活", "其他爱护生态环境的文明行为规范"]⟩
theorem rule_32969c8180e7_8 (e : Evidence) :
    confirmed check_32969c8180e7_8 e = true ↔ e.sameCase = true ∧ e.common check_32969c8180e7_8.head = .yes ∧
      (∃ s ∈ check_32969c8180e7_8.items, matched check_32969c8180e7_8 e s = true) ∧
      (requiresAll check_32969c8180e7_8.mode = true → ∀ s ∈ check_32969c8180e7_8.items, accounted check_32969c8180e7_8 e s = true) :=
  confirmed_iff check_32969c8180e7_8 e
set_option maxRecDepth 4096 in
example : tests check_32969c8180e7_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
