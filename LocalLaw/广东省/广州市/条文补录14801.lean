import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第六条（节选）　信息使用部门应当将获取的信息用于本部门履行职责需要，
将字限定与同案行为核对
-/
def check_7def60b050f4_6 : Rule :=
  ⟨"信息使用部门", false, .object, "获取的信息", "用于", "本部门履行职责需要"⟩
theorem rule_7def60b050f4_6 (e : Evidence) :
    review check_7def60b050f4_6 e = .matched ↔ confirmed check_7def60b050f4_6 e :=
  matched_iff check_7def60b050f4_6 e
example : tests check_7def60b050f4_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
