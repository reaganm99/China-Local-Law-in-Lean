import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第三十条（节选）　市、县（市、区）人民政府应当统筹本行政区域内的水库水质保护工作，组织水行政、生态环境、自然资源、农业农村、林业等部门建立水库水质保护协调联动机制，指导、督促、研究和协调解决下列重大事项：（一）水库污染的综合整治；（二）重大水库水质污染事故的查处；（三）不符合水库水质保护和污染防治要求项目设施的搬迁、关闭、拆除等重大问题；（四）需要协调解决的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_63b72d68c5c6_30 : Rule :=
  ⟨"市、县（市、区）人民政府应当统筹本行政区域内的水库水质保护工作，组织水行政、生态环境、自然资源、农业农村、林业等部门建立水库水质保护协调联动机制，指导、督促、研究和协调解决下列重大事项：", .candidate, ["水库污染的综合整治", "重大水库水质污染事故的查处", "不符合水库水质保护和污染防治要求项目设施的搬迁、关闭、拆除等重大问题", "需要协调解决的其他事项"]⟩
theorem rule_63b72d68c5c6_30 (e : Evidence) :
    confirmed check_63b72d68c5c6_30 e = true ↔ e.sameCase = true ∧ e.common check_63b72d68c5c6_30.head = .yes ∧
      (∃ s ∈ check_63b72d68c5c6_30.items, matched check_63b72d68c5c6_30 e s = true) ∧
      (requiresAll check_63b72d68c5c6_30.mode = true → ∀ s ∈ check_63b72d68c5c6_30.items, accounted check_63b72d68c5c6_30 e s = true) :=
  confirmed_iff check_63b72d68c5c6_30 e
set_option maxRecDepth 4096 in
example : tests check_63b72d68c5c6_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
