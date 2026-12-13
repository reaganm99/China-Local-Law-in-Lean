import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十五条（节选）　建设单位应当与选聘的物业服务人签订书面的前期物业服务合同。
与字限定与同案行为核对
-/
def check_f185a5f37f86_35 : Rule :=
  ⟨"建设单位", false, .withParty, "选聘的物业服务人", "签订", "书面的前期物业服务合同"⟩
theorem rule_f185a5f37f86_35 (e : Evidence) :
    review check_f185a5f37f86_35 e = .matched ↔ confirmed check_f185a5f37f86_35 e :=
  matched_iff check_f185a5f37f86_35 e
example : tests check_f185a5f37f86_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
