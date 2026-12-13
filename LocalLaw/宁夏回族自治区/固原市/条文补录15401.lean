import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第十八条（节选）　有下列事迹的单位或者个人，由市、区人民政府及其文物行政部门给予表彰或者奖励：（一）在须弥山石窟文物和科学保护技术的研究、应用中成绩突出的；（二）与损毁、破坏、盗窃须弥山石窟文物等违法犯罪行为作坚决斗争的；（三）在自然灾害和突发事件中抢救、保护须弥山石窟文物有功的；（四）将个人收藏的与须弥山石窟有关重要文物捐献给国家或者为须弥山石窟文物保护事业作出捐赠的；（五）发现须弥山石窟文物及时上报或者上交，使文物得到保护的。
连续编号分项核对·列举事项的分项归属
-/
def check_03a2da79ab3e_18 : Rule :=
  ⟨"有下列事迹的单位或者个人，由市、区人民政府及其文物行政部门给予表彰或者奖励：", .candidate, ["在须弥山石窟文物和科学保护技术的研究、应用中成绩突出的", "与损毁、破坏、盗窃须弥山石窟文物等违法犯罪行为作坚决斗争的", "在自然灾害和突发事件中抢救、保护须弥山石窟文物有功的", "将个人收藏的与须弥山石窟有关重要文物捐献给国家或者为须弥山石窟文物保护事业作出捐赠的", "发现须弥山石窟文物及时上报或者上交，使文物得到保护的"]⟩
theorem rule_03a2da79ab3e_18 (e : Evidence) :
    confirmed check_03a2da79ab3e_18 e = true ↔ e.sameCase = true ∧ e.common check_03a2da79ab3e_18.head = .yes ∧
      (∃ s ∈ check_03a2da79ab3e_18.items, matched check_03a2da79ab3e_18 e s = true) ∧
      (requiresAll check_03a2da79ab3e_18.mode = true → ∀ s ∈ check_03a2da79ab3e_18.items, accounted check_03a2da79ab3e_18 e s = true) :=
  confirmed_iff check_03a2da79ab3e_18 e
set_option maxRecDepth 4096 in
example : tests check_03a2da79ab3e_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
