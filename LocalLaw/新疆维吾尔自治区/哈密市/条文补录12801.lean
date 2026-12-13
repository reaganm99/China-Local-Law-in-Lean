import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第九条（节选）　村（居）民委员会协助做好下列服务工作:（一）开展居家养老信息登记工作，了解辖区内老年人健康状况、家庭情况和服务需求；（二）定期探访高龄、独居、特殊困难等居家老年人，掌握老年人生活基本情况，帮助解决问题并做好探访记录；（三）组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动；（四）提供居家养老服务资源信息，收集处理居家养老服务的意见建议；（五）教育、引导和督促村（居）民依法履行赡养、扶养义务，调解养老纠纷；（六）其他居家养老服务相关工作。
列举事项的分项归属
-/
def check_794d13e6434f_9 : Rule :=
  ⟨"村（居）民委员会协助做好下列服务工作:", .candidate, ["开展居家养老信息登记工作，了解辖区内老年人健康状况、家庭情况和服务需求", "定期探访高龄、独居、特殊困难等居家老年人，掌握老年人生活基本情况，帮助解决问题并做好探访记录", "组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动", "提供居家养老服务资源信息，收集处理居家养老服务的意见建议", "教育、引导和督促村（居）民依法履行赡养、扶养义务，调解养老纠纷", "其他居家养老服务相关工作"]⟩
theorem rule_794d13e6434f_9 (e : Evidence) :
    confirmed check_794d13e6434f_9 e = true ↔ e.sameCase = true ∧ e.common check_794d13e6434f_9.head = .yes ∧
      (∃ s ∈ check_794d13e6434f_9.items, matched check_794d13e6434f_9 e s = true) ∧
      (requiresAll check_794d13e6434f_9.mode = true → ∀ s ∈ check_794d13e6434f_9.items, accounted check_794d13e6434f_9 e s = true) :=
  confirmed_iff check_794d13e6434f_9 e
set_option maxRecDepth 4096 in
example : tests check_794d13e6434f_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
