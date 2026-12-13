import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第二十四条（节选）　有关单位和个人在营商环境改革创新工作中出现失误或者偏差，符合以下条件的，可以免除或者减轻责任：（一）符合国家改革方向和政策取向；（二）决策及其执行程序符合法律法规规定；（三）履行勤勉尽责义务未造成损失；（四）主动挽回损失或者有效阻止危害结果发生；（五）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_6de6d2071930_24 : Rule :=
  ⟨"有关单位和个人在营商环境改革创新工作中出现失误或者偏差，符合以下条件的，可以免除或者减轻责任：", .candidate, ["符合国家改革方向和政策取向", "决策及其执行程序符合法律法规规定", "履行勤勉尽责义务未造成损失", "主动挽回损失或者有效阻止危害结果发生", "法律、法规规定的其他情形"]⟩
theorem rule_6de6d2071930_24 (e : Evidence) :
    confirmed check_6de6d2071930_24 e = true ↔ e.sameCase = true ∧ e.common check_6de6d2071930_24.head = .yes ∧
      (∃ s ∈ check_6de6d2071930_24.items, matched check_6de6d2071930_24 e s = true) ∧
      (requiresAll check_6de6d2071930_24.mode = true → ∀ s ∈ check_6de6d2071930_24.items, accounted check_6de6d2071930_24 e s = true) :=
  confirmed_iff check_6de6d2071930_24 e
set_option maxRecDepth 4096 in
example : tests check_6de6d2071930_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
