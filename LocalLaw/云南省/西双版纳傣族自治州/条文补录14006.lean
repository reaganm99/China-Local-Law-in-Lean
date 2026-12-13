import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处、农场社区管委会负责辖区范围内的乡村清洁工作，履行下列职责：（一）制定和组织实施乡村清洁工作计划，制定和落实乡村清洁责任制；（二）组织实施或者协助实施乡村清洁基础设施建设，维护和管理乡村清洁设施设备；（三）组织开展垃圾收集、转运、处理和污水治理；（四）监督管理和检查评估乡村清洁工作；（五）指导村（居）民委员会和辖区内有关单位开展乡村清洁活动；（六）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_7444f6a4f3d9_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、农场社区管委会负责辖区范围内的乡村清洁工作，履行下列职责：", .role, ["制定和组织实施乡村清洁工作计划，制定和落实乡村清洁责任制", "组织实施或者协助实施乡村清洁基础设施建设，维护和管理乡村清洁设施设备", "组织开展垃圾收集、转运、处理和污水治理", "监督管理和检查评估乡村清洁工作", "指导村（居）民委员会和辖区内有关单位开展乡村清洁活动", "其他有关乡村清洁的事项"]⟩
theorem rule_7444f6a4f3d9_8 (e : Evidence) :
    confirmed check_7444f6a4f3d9_8 e = true ↔ e.sameCase = true ∧ e.common check_7444f6a4f3d9_8.head = .yes ∧
      (∃ s ∈ check_7444f6a4f3d9_8.items, matched check_7444f6a4f3d9_8 e s = true) ∧
      (requiresAll check_7444f6a4f3d9_8.mode = true → ∀ s ∈ check_7444f6a4f3d9_8.items, accounted check_7444f6a4f3d9_8 e s = true) :=
  confirmed_iff check_7444f6a4f3d9_8 e
set_option maxRecDepth 4096 in
example : tests check_7444f6a4f3d9_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
