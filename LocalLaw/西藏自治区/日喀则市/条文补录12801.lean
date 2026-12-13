import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十四条（节选）　主席团常务主席的职责：（一）对属于主席团职责范围内的事项向主席团提出建议；（二）可以召集代表团团长会议，就议案和有关报告的重大问题听取各代表团审议意见并向主席团报告；（三）必要时对会议日程安排作出调整；（四）根据主席团的授权，处理主席团职责范围内的其他事项。
职责清单中适用项目的记录
-/
def check_64f67de40245_14 : Rule :=
  ⟨"主席团常务主席的职责：", .role, ["对属于主席团职责范围内的事项向主席团提出建议", "可以召集代表团团长会议，就议案和有关报告的重大问题听取各代表团审议意见并向主席团报告", "必要时对会议日程安排作出调整", "根据主席团的授权，处理主席团职责范围内的其他事项"]⟩
theorem rule_64f67de40245_14 (e : Evidence) :
    confirmed check_64f67de40245_14 e = true ↔ e.sameCase = true ∧ e.common check_64f67de40245_14.head = .yes ∧
      (∃ s ∈ check_64f67de40245_14.items, matched check_64f67de40245_14 e s = true) ∧
      (requiresAll check_64f67de40245_14.mode = true → ∀ s ∈ check_64f67de40245_14.items, accounted check_64f67de40245_14 e s = true) :=
  confirmed_iff check_64f67de40245_14 e
set_option maxRecDepth 4096 in
example : tests check_64f67de40245_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十条（节选）　城镇内涝防治设施的建设、管理、维护按照以下职责分工：（一）城镇内涝防治基础设施的建设，由住房和城乡建设部门负责；（二）城镇内涝防治基础设施的管理、维护，由城市管理部门负责。
列举事项的分项归属
-/
def check_923ae85274b8_20 : Rule :=
  ⟨"城镇内涝防治设施的建设、管理、维护按照以下职责分工：", .candidate, ["城镇内涝防治基础设施的建设，由住房和城乡建设部门负责", "城镇内涝防治基础设施的管理、维护，由城市管理部门负责"]⟩
theorem rule_923ae85274b8_20 (e : Evidence) :
    confirmed check_923ae85274b8_20 e = true ↔ e.sameCase = true ∧ e.common check_923ae85274b8_20.head = .yes ∧
      (∃ s ∈ check_923ae85274b8_20.items, matched check_923ae85274b8_20 e s = true) ∧
      (requiresAll check_923ae85274b8_20.mode = true → ∀ s ∈ check_923ae85274b8_20.items, accounted check_923ae85274b8_20 e s = true) :=
  confirmed_iff check_923ae85274b8_20 e
set_option maxRecDepth 4096 in
example : tests check_923ae85274b8_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第三十条（节选）　市、县（区）人民政府水行政主管部门及其工作人员履行河道采砂监督检查职责时，有权采取下列措施：（一）进入现场进行调查取证；（二）要求被检查单位或者个人提供有关文件、证照、资料；（三）要求被检查单位或者个人就执行本条例的有关问题作出说明；（四）责令被检查单位或者个人停止违反本条例的行为，履行法定义务。
列举事项的分项归属
-/
def check_014df20eb905_30 : Rule :=
  ⟨"市、县（区）人民政府水行政主管部门及其工作人员履行河道采砂监督检查职责时，有权采取下列措施：", .candidate, ["进入现场进行调查取证", "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就执行本条例的有关问题作出说明", "责令被检查单位或者个人停止违反本条例的行为，履行法定义务"]⟩
theorem rule_014df20eb905_30 (e : Evidence) :
    confirmed check_014df20eb905_30 e = true ↔ e.sameCase = true ∧ e.common check_014df20eb905_30.head = .yes ∧
      (∃ s ∈ check_014df20eb905_30.items, matched check_014df20eb905_30 e s = true) ∧
      (requiresAll check_014df20eb905_30.mode = true → ∀ s ∈ check_014df20eb905_30.items, accounted check_014df20eb905_30 e s = true) :=
  confirmed_iff check_014df20eb905_30 e
set_option maxRecDepth 4096 in
example : tests check_014df20eb905_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
