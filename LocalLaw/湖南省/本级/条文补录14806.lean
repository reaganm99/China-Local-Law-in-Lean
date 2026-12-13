import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第二十一条（节选）　符合政务数据共享条件的，政务数据提供部门应当在规定期限内予以共享。
在字限定与同案行为核对
-/
def check_466adab482f1_21 : Rule :=
  ⟨"符合政务数据共享条件的，政务数据提供部门", false, .setting, "规定期限内", "予以", "共享"⟩
theorem rule_466adab482f1_21 (e : Evidence) :
    review check_466adab482f1_21 e = .matched ↔ confirmed check_466adab482f1_21 e :=
  matched_iff check_466adab482f1_21 e
example : tests check_466adab482f1_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
