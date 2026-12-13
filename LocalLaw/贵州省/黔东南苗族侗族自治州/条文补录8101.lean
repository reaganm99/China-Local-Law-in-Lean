import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第七条（节选）　自治州人民代表大会主席团（以下简称主席团）、常务委员会、自治州人民政府、自治州人民代表大会各专门委员会、一个代表团或者自治州人民代表大会十名以上代表联名，可以向自治州人民代表大会提出单行条例案和地方性法规案。
向字限定与同案行为核对
-/
def check_0e5a96aecc88_7 : Rule :=
  ⟨"自治州人民代表大会主席团（以下简称主席团）、常务委员会、自治州人民政府、自治州人民代表大会各专门委员会、一个代表团或者自治州人民代表大会十名以上代表联名，", true, .toward, "自治州人民代表大会", "提出", "单行条例案和地方性法规案"⟩
theorem rule_0e5a96aecc88_7 (e : Evidence) :
    review check_0e5a96aecc88_7 e = .matched ↔ confirmed check_0e5a96aecc88_7 e :=
  matched_iff check_0e5a96aecc88_7 e
example : tests check_0e5a96aecc88_7 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
