import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第十三条（节选）　村民委员会根据本村实际情况组织制定和完善乡村清洁村规民约，将下列事项纳入村规民约的内容：（一）保洁员的雇用、保洁费的筹集和使用；（二）村民清扫打理自家庭院、房前屋后卫生的行为规范；（三）生产、生活废弃物的处理规范；（四）维护乡村公共环境卫生的行为规范；（五）爱护乡村清洁设施的行为规范；（六）违反乡村清洁村规民约的处理措施。
列举事项的分项归属
-/
def check_72bb4eca39cd_13 : Rule :=
  ⟨"村民委员会根据本村实际情况组织制定和完善乡村清洁村规民约，将下列事项纳入村规民约的内容：", .candidate, ["保洁员的雇用、保洁费的筹集和使用", "村民清扫打理自家庭院、房前屋后卫生的行为规范", "生产、生活废弃物的处理规范", "维护乡村公共环境卫生的行为规范", "爱护乡村清洁设施的行为规范", "违反乡村清洁村规民约的处理措施"]⟩
theorem rule_72bb4eca39cd_13 (e : Evidence) :
    confirmed check_72bb4eca39cd_13 e = true ↔ e.sameCase = true ∧ e.common check_72bb4eca39cd_13.head = .yes ∧
      (∃ s ∈ check_72bb4eca39cd_13.items, matched check_72bb4eca39cd_13 e s = true) ∧
      (requiresAll check_72bb4eca39cd_13.mode = true → ∀ s ∈ check_72bb4eca39cd_13.items, accounted check_72bb4eca39cd_13 e s = true) :=
  confirmed_iff check_72bb4eca39cd_13 e
set_option maxRecDepth 4096 in
example : tests check_72bb4eca39cd_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十七条（节选）　主席团常务主席处理下列事项：（一）召集并主持主席团会议；（二）对会议日程安排作必要调整；（三）就拟提请主席团审议事项，听取大会秘书处和有关委员会的报告，向主席团提出建议；（四）召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；（五）就重大的专门性问题召集代表团推选的有关代表进行讨论，要求自治区人民政府有关主管部门以及其他有关机关负责人到讨论现场汇报情况，回答问题，并将讨论的情况和意见向主席团报告；（六）其他需要由主席团常务主席处理的事项。
列举事项的分项归属
-/
def check_b0c84ee8f95e_17 : Rule :=
  ⟨"主席团常务主席处理下列事项：", .candidate, ["召集并主持主席团会议", "对会议日程安排作必要调整", "就拟提请主席团审议事项，听取大会秘书处和有关委员会的报告，向主席团提出建议", "召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", "就重大的专门性问题召集代表团推选的有关代表进行讨论，要求自治区人民政府有关主管部门以及其他有关机关负责人到讨论现场汇报情况，回答问题，并将讨论的情况和意见向主席团报告", "其他需要由主席团常务主席处理的事项"]⟩
theorem rule_b0c84ee8f95e_17 (e : Evidence) :
    confirmed check_b0c84ee8f95e_17 e = true ↔ e.sameCase = true ∧ e.common check_b0c84ee8f95e_17.head = .yes ∧
      (∃ s ∈ check_b0c84ee8f95e_17.items, matched check_b0c84ee8f95e_17 e s = true) ∧
      (requiresAll check_b0c84ee8f95e_17.mode = true → ∀ s ∈ check_b0c84ee8f95e_17.items, accounted check_b0c84ee8f95e_17 e s = true) :=
  confirmed_iff check_b0c84ee8f95e_17 e
set_option maxRecDepth 4096 in
example : tests check_b0c84ee8f95e_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
