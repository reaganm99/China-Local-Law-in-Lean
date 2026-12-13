import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十七条（节选）　村（居）民委员会协助乡镇人民政府和街道办事处做好下列居家养老服务工作：（一）开展居家养老信息登记工作，了解辖区内老年人健康状况、家庭情况和服务需求；（二）定期探访高龄、独居、失能、残疾、特殊困难等居家老年人，掌握老年人生活基本情况，帮助解决问题并做好探访记录；（三）提供居家养老服务资源信息，收集处理居家养老服务的意见建议；（四）教育、引导和督促村（居）民依法履行赡养、扶养义务，调解养老纠纷；（五）其他居家养老服务相关工作。
列举事项的分项归属
-/
def check_c46b76b7736f_17 : Rule :=
  ⟨"村（居）民委员会协助乡镇人民政府和街道办事处做好下列居家养老服务工作：", .candidate, ["开展居家养老信息登记工作，了解辖区内老年人健康状况、家庭情况和服务需求", "定期探访高龄、独居、失能、残疾、特殊困难等居家老年人，掌握老年人生活基本情况，帮助解决问题并做好探访记录", "提供居家养老服务资源信息，收集处理居家养老服务的意见建议", "教育、引导和督促村（居）民依法履行赡养、扶养义务，调解养老纠纷", "其他居家养老服务相关工作"]⟩
theorem rule_c46b76b7736f_17 (e : Evidence) :
    confirmed check_c46b76b7736f_17 e = true ↔ e.sameCase = true ∧ e.common check_c46b76b7736f_17.head = .yes ∧
      (∃ s ∈ check_c46b76b7736f_17.items, matched check_c46b76b7736f_17 e s = true) ∧
      (requiresAll check_c46b76b7736f_17.mode = true → ∀ s ∈ check_c46b76b7736f_17.items, accounted check_c46b76b7736f_17 e s = true) :=
  confirmed_iff check_c46b76b7736f_17 e
set_option maxRecDepth 4096 in
example : tests check_c46b76b7736f_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十一条（节选）　下列区域为高标准农田建设禁止区域：（一）严格管控类耕地；（二）生态保护红线内区域；（三）退耕还林区；（四）河流、湖泊、水库水面及其保护范围等区域；（五）建设禁止的其他区域。
列举禁令的行为命中
-/
def check_04415d1bb956_11 : Rule :=
  ⟨"下列区域为高标准农田建设禁止区域：", .prohibited, ["严格管控类耕地", "生态保护红线内区域", "退耕还林区", "河流、湖泊、水库水面及其保护范围等区域", "建设禁止的其他区域"]⟩
theorem rule_04415d1bb956_11 (e : Evidence) :
    confirmed check_04415d1bb956_11 e = true ↔ e.sameCase = true ∧ e.common check_04415d1bb956_11.head = .yes ∧
      (∃ s ∈ check_04415d1bb956_11.items, matched check_04415d1bb956_11 e s = true) ∧
      (requiresAll check_04415d1bb956_11.mode = true → ∀ s ∈ check_04415d1bb956_11.items, accounted check_04415d1bb956_11 e s = true) :=
  confirmed_iff check_04415d1bb956_11 e
set_option maxRecDepth 4096 in
example : tests check_04415d1bb956_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
