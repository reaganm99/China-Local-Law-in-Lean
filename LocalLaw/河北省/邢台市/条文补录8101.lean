import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十九条（节选）　未成年人的父母或者其他监护人应当与中小学校、幼儿园、婴幼儿照护服务机构主动沟通、密切配合，
与字限定与同案行为核对
-/
def check_bae0cf870a55_19 : Rule :=
  ⟨"未成年人的父母或者其他监护人", false, .withParty, "中小学校、幼儿园、婴幼儿照护服务机构主动沟通、密切", "配合", ""⟩
theorem rule_bae0cf870a55_19 (e : Evidence) :
    review check_bae0cf870a55_19 e = .matched ↔ confirmed check_bae0cf870a55_19 e :=
  matched_iff check_bae0cf870a55_19 e
example : tests check_bae0cf870a55_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
