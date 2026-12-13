import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第七条（节选）　自治区人大法制委员会、设区的市和县级人大常委会办事机构应当对执法检查的项目建议进行综合平衡，
对字限定与同案行为核对
-/
def check_8472b5f24357_7 : Rule :=
  ⟨"自治区人大法制委员会、设区的市和县级人大常委会办事机构", false, .regarding, "执法检查的项目建议", "进行", "综合平衡"⟩
theorem rule_8472b5f24357_7 (e : Evidence) :
    review check_8472b5f24357_7 e = .matched ↔ confirmed check_8472b5f24357_7 e :=
  matched_iff check_8472b5f24357_7 e
example : tests check_8472b5f24357_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
