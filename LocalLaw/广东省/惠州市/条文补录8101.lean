import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第五十一条（节选）　常务委员会法制工作机构可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_7ec086671e9d_51 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_7ec086671e9d_51 (e : Evidence) :
    review check_7ec086671e9d_51 e = .matched ↔ confirmed check_7ec086671e9d_51 e :=
  matched_iff check_7ec086671e9d_51 e
example : tests check_7ec086671e9d_51 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
