import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第三十条（节选）　市、大运河沿线县（区）人民政府有关主管部门应当与大运河沿线相关市、县（市、区）人民政府有关主管部门建立大运河文化保护传承利用联合执法协作机制，
与字限定与同案行为核对
-/
def check_ac8b46ac042b_30 : Rule :=
  ⟨"市、大运河沿线县（区）人民政府有关主管部门", false, .withParty, "大运河沿线相关市、县（市、区）人民政府有关主管部门", "建立", "大运河文化保护传承利用联合执法协作机制"⟩
theorem rule_ac8b46ac042b_30 (e : Evidence) :
    review check_ac8b46ac042b_30 e = .matched ↔ confirmed check_ac8b46ac042b_30 e :=
  matched_iff check_ac8b46ac042b_30 e
example : tests check_ac8b46ac042b_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
