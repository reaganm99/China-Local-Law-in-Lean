import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第六条（节选）　市、县（区）人民政府文化行政部门是本行政区域民间传世铜鼓保护的主管部门，负责本行政区域内民间传世铜鼓的普查、认定、保护及监督管理等工作：（一）制定和实施民间传世铜鼓保护、利用、传承等规划和计划；（二）负责民间传世铜鼓普查、认定，形成保护名录并报送上级主管部门和同级公安机关备案；（三）为民间传世铜鼓的保护、利用、传承、修复等提供指导和服务。
连续编号分项核对·列举事项的分项归属
-/
def check_f16056c8603f_6 : Rule :=
  ⟨"市、县（区）人民政府文化行政部门是本行政区域民间传世铜鼓保护的主管部门，负责本行政区域内民间传世铜鼓的普查、认定、保护及监督管理等工作：", .candidate, ["制定和实施民间传世铜鼓保护、利用、传承等规划和计划", "负责民间传世铜鼓普查、认定，形成保护名录并报送上级主管部门和同级公安机关备案", "为民间传世铜鼓的保护、利用、传承、修复等提供指导和服务"]⟩
theorem rule_f16056c8603f_6 (e : Evidence) :
    confirmed check_f16056c8603f_6 e = true ↔ e.sameCase = true ∧ e.common check_f16056c8603f_6.head = .yes ∧
      (∃ s ∈ check_f16056c8603f_6.items, matched check_f16056c8603f_6 e s = true) ∧
      (requiresAll check_f16056c8603f_6.mode = true → ∀ s ∈ check_f16056c8603f_6.items, accounted check_f16056c8603f_6 e s = true) :=
  confirmed_iff check_f16056c8603f_6 e
set_option maxRecDepth 4096 in
example : tests check_f16056c8603f_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
