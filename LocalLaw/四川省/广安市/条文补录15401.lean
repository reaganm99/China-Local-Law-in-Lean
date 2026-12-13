import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十四条（节选）　市、县级承担红色资源保护传承指导工作的机构应当会同有关部门（单位）加强对红色资源及其所承载的革命历史的研究，支持党史部门、党校（干部学院）、高等院校、科研机构等开展下列研究工作：（一）对华蓥山起义等红色资源的研究；（二）对毕占云、柴云振等革命先辈、英雄模范精神的研究阐释；（三）对老区精神、红岩精神、抗美援朝精神、改革开放精神、脱贫攻坚精神等的研究；（四）其他红色资源保护传承的研究交流活动。
连续编号分项核对·列举事项的分项归属
-/
def check_f9e301db3516_24 : Rule :=
  ⟨"市、县级承担红色资源保护传承指导工作的机构应当会同有关部门（单位）加强对红色资源及其所承载的革命历史的研究，支持党史部门、党校（干部学院）、高等院校、科研机构等开展下列研究工作：", .candidate, ["对华蓥山起义等红色资源的研究", "对毕占云、柴云振等革命先辈、英雄模范精神的研究阐释", "对老区精神、红岩精神、抗美援朝精神、改革开放精神、脱贫攻坚精神等的研究", "其他红色资源保护传承的研究交流活动"]⟩
theorem rule_f9e301db3516_24 (e : Evidence) :
    confirmed check_f9e301db3516_24 e = true ↔ e.sameCase = true ∧ e.common check_f9e301db3516_24.head = .yes ∧
      (∃ s ∈ check_f9e301db3516_24.items, matched check_f9e301db3516_24 e s = true) ∧
      (requiresAll check_f9e301db3516_24.mode = true → ∀ s ∈ check_f9e301db3516_24.items, accounted check_f9e301db3516_24 e s = true) :=
  confirmed_iff check_f9e301db3516_24 e
set_option maxRecDepth 4096 in
example : tests check_f9e301db3516_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
