import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三十五条（节选）　从事水产养殖的单位和个人，应当对排出尾水进行科学处理，
对字限定与同案行为核对
-/
def check_3e0cae0666fa_35 : Rule :=
  ⟨"从事水产养殖的单位和个人，", false, .regarding, "排出尾水", "进行", "科学处理"⟩
theorem rule_3e0cae0666fa_35 (e : Evidence) :
    review check_3e0cae0666fa_35 e = .matched ↔ confirmed check_3e0cae0666fa_35 e :=
  matched_iff check_3e0cae0666fa_35 e
example : tests check_3e0cae0666fa_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
