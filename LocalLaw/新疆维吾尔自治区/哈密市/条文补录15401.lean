import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十四条（节选）　市、区（县）人民政府应当鼓励和支持下列非物质文化遗产保护活动：（一）社会力量对非物质文化遗产进行宣传普及、传承保护和开发利用；（二）社会力量对民间传统文化艺术进行挖掘、整理、研究或者进行交流与合作；（三）教育研究机构、有名望的老艺人对具有地方特色的民间传统工艺和民间手工艺进行传授；（四）建设非物质文化遗产生产性保护示范基地或者产业园区；（五）其他非物质文化遗产保护活动。
连续编号分项核对·列举事项的分项归属
-/
def check_982e49a788dd_24 : Rule :=
  ⟨"市、区（县）人民政府应当鼓励和支持下列非物质文化遗产保护活动：", .candidate, ["社会力量对非物质文化遗产进行宣传普及、传承保护和开发利用", "社会力量对民间传统文化艺术进行挖掘、整理、研究或者进行交流与合作", "教育研究机构、有名望的老艺人对具有地方特色的民间传统工艺和民间手工艺进行传授", "建设非物质文化遗产生产性保护示范基地或者产业园区", "其他非物质文化遗产保护活动"]⟩
theorem rule_982e49a788dd_24 (e : Evidence) :
    confirmed check_982e49a788dd_24 e = true ↔ e.sameCase = true ∧ e.common check_982e49a788dd_24.head = .yes ∧
      (∃ s ∈ check_982e49a788dd_24.items, matched check_982e49a788dd_24 e s = true) ∧
      (requiresAll check_982e49a788dd_24.mode = true → ∀ s ∈ check_982e49a788dd_24.items, accounted check_982e49a788dd_24 e s = true) :=
  confirmed_iff check_982e49a788dd_24 e
set_option maxRecDepth 4096 in
example : tests check_982e49a788dd_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
