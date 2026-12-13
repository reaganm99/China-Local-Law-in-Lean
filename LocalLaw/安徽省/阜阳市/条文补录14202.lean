import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第二十三条（节选）　在社区文明和谐方面，重点治理下列不文明行为：（一）违法搭建建（构）筑物；（二）在走道、楼梯间、安全出口等公共区域私拉电线为电动车充电；（三）在楼道等公共区域堆放杂物；（四）违反规定装修作业或者室内产生噪声，对周围居民造成环境噪声污染；（五）占用、损毁公共绿地，损坏公共设施设备；（六）遛犬不牵绳、不即时清理宠物粪便。
列举事项的分项归属
-/
def check_a05c95beddff_23 : Rule :=
  ⟨"在社区文明和谐方面，重点治理下列不文明行为：", .candidate, ["违法搭建建（构）筑物", "在走道、楼梯间、安全出口等公共区域私拉电线为电动车充电", "在楼道等公共区域堆放杂物", "违反规定装修作业或者室内产生噪声，对周围居民造成环境噪声污染", "占用、损毁公共绿地，损坏公共设施设备", "遛犬不牵绳、不即时清理宠物粪便"]⟩
theorem rule_a05c95beddff_23 (e : Evidence) :
    confirmed check_a05c95beddff_23 e = true ↔ e.sameCase = true ∧ e.common check_a05c95beddff_23.head = .yes ∧
      (∃ s ∈ check_a05c95beddff_23.items, matched check_a05c95beddff_23 e s = true) ∧
      (requiresAll check_a05c95beddff_23.mode = true → ∀ s ∈ check_a05c95beddff_23.items, accounted check_a05c95beddff_23 e s = true) :=
  confirmed_iff check_a05c95beddff_23 e
set_option maxRecDepth 4096 in
example : tests check_a05c95beddff_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
