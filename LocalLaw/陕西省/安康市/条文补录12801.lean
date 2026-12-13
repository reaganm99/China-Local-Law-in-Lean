import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第五条（节选）　本市历史文化街区保护对象包括：（一）历史文化街区内的历史建筑、古井、石刻等；（二）历史文化街区的历史风貌、空间尺度和景观环境等；（三）历史文化街区内街道、历史建筑等的传统名称；（四）历史文化街区内其他具有重要纪念意义、教育意义和文化价值的保护对象。
列举事项的分项归属
-/
def check_32044757cabb_5 : Rule :=
  ⟨"本市历史文化街区保护对象包括：", .candidate, ["历史文化街区内的历史建筑、古井、石刻等", "历史文化街区的历史风貌、空间尺度和景观环境等", "历史文化街区内街道、历史建筑等的传统名称", "历史文化街区内其他具有重要纪念意义、教育意义和文化价值的保护对象"]⟩
theorem rule_32044757cabb_5 (e : Evidence) :
    confirmed check_32044757cabb_5 e = true ↔ e.sameCase = true ∧ e.common check_32044757cabb_5.head = .yes ∧
      (∃ s ∈ check_32044757cabb_5.items, matched check_32044757cabb_5 e s = true) ∧
      (requiresAll check_32044757cabb_5.mode = true → ∀ s ∈ check_32044757cabb_5.items, accounted check_32044757cabb_5 e s = true) :=
  confirmed_iff check_32044757cabb_5 e
set_option maxRecDepth 4096 in
example : tests check_32044757cabb_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
