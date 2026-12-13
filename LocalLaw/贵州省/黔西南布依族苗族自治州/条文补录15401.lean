import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第五条（节选）　人力资源和社会保障部门除依法做好职责范围内救助服务工作以外，还负责牵头指导协调农民工人身损害救助服务工作，包括：（一）受理、分流、转办救助服务申请；（二）督促落实救助服务工作；（三）综合研判救助服务情况，提出意见建议；（四）同级人民政府交办的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_f4e25d1c64d6_5 : Rule :=
  ⟨"人力资源和社会保障部门除依法做好职责范围内救助服务工作以外，还负责牵头指导协调农民工人身损害救助服务工作，包括：", .candidate, ["受理、分流、转办救助服务申请", "督促落实救助服务工作", "综合研判救助服务情况，提出意见建议", "同级人民政府交办的其他工作"]⟩
theorem rule_f4e25d1c64d6_5 (e : Evidence) :
    confirmed check_f4e25d1c64d6_5 e = true ↔ e.sameCase = true ∧ e.common check_f4e25d1c64d6_5.head = .yes ∧
      (∃ s ∈ check_f4e25d1c64d6_5.items, matched check_f4e25d1c64d6_5 e s = true) ∧
      (requiresAll check_f4e25d1c64d6_5.mode = true → ∀ s ∈ check_f4e25d1c64d6_5.items, accounted check_f4e25d1c64d6_5 e s = true) :=
  confirmed_iff check_f4e25d1c64d6_5 e
set_option maxRecDepth 4096 in
example : tests check_f4e25d1c64d6_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第十七条（节选）　农民工遭受人身损害造成生活困难或者陷入其他困境的，可以按照有关规定向政府及有关部门、单位申请以下救助：（一）临时救助、困难帮扶；（二）最低生活保障、特困人员供养以及医疗救助、就业救助、教育救助、住房救助等；（三）法律法规、国家和省、州规定的其他救助事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f4e25d1c64d6_17 : Rule :=
  ⟨"农民工遭受人身损害造成生活困难或者陷入其他困境的，可以按照有关规定向政府及有关部门、单位申请以下救助：", .candidate, ["临时救助、困难帮扶", "最低生活保障、特困人员供养以及医疗救助、就业救助、教育救助、住房救助等", "法律法规、国家和省、州规定的其他救助事项"]⟩
theorem rule_f4e25d1c64d6_17 (e : Evidence) :
    confirmed check_f4e25d1c64d6_17 e = true ↔ e.sameCase = true ∧ e.common check_f4e25d1c64d6_17.head = .yes ∧
      (∃ s ∈ check_f4e25d1c64d6_17.items, matched check_f4e25d1c64d6_17 e s = true) ∧
      (requiresAll check_f4e25d1c64d6_17.mode = true → ∀ s ∈ check_f4e25d1c64d6_17.items, accounted check_f4e25d1c64d6_17 e s = true) :=
  confirmed_iff check_f4e25d1c64d6_17 e
set_option maxRecDepth 4096 in
example : tests check_f4e25d1c64d6_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
