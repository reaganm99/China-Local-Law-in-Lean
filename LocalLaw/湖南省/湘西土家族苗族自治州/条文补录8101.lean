import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第五十条（节选）　州人民代表大会常务委员会法制工作委员会可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_01bc652ff294_50 : Rule :=
  ⟨"州人民代表大会常务委员会法制工作委员会", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_01bc652ff294_50 (e : Evidence) :
    review check_01bc652ff294_50 e = .matched ↔ confirmed check_01bc652ff294_50 e :=
  matched_iff check_01bc652ff294_50 e
example : tests check_01bc652ff294_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
