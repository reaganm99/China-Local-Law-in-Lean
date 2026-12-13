import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第四十条（节选）　城市管理相关部门应当对街道办事处、乡镇人民政府在赋权范围内行使行政职权进行指导和培训，
对字限定与同案行为核对
-/
def check_750efd66a66d_40 : Rule :=
  ⟨"城市管理相关部门", false, .regarding, "街道办事处、乡镇人民政府在赋权范围内行使行政职权", "进行", "指导和培训"⟩
theorem rule_750efd66a66d_40 (e : Evidence) :
    review check_750efd66a66d_40 e = .matched ↔ confirmed check_750efd66a66d_40 e :=
  matched_iff check_750efd66a66d_40 e
example : tests check_750efd66a66d_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
