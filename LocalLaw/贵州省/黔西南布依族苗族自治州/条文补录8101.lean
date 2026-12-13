import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第六条（节选）　自治州人民代表大会主席团（以下简称主席团）、常务委员会、自治州人民政府、自治州人民代表大会有关专门委员会（以下简称有关专门委员会）、一个代表团或者自治州人民代表大会代表十人以上联名，可以向自治州人民代表大会提出单行条例案和地方性法规案。
向字限定与同案行为核对
-/
def check_236d998a8ac7_6 : Rule :=
  ⟨"自治州人民代表大会主席团（以下简称主席团）、常务委员会、自治州人民政府、自治州人民代表大会有关专门委员会（以下简称有关专门委员会）、一个代表团或者自治州人民代表大会代表十人以上联名，", true, .toward, "自治州人民代表大会", "提出", "单行条例案和地方性法规案"⟩
theorem rule_236d998a8ac7_6 (e : Evidence) :
    review check_236d998a8ac7_6 e = .matched ↔ confirmed check_236d998a8ac7_6 e :=
  matched_iff check_236d998a8ac7_6 e
example : tests check_236d998a8ac7_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
