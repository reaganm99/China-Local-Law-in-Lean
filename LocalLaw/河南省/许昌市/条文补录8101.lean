import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第八条（节选）　市人民政府应当与郑州市、开封市、周口市人民政府加强区域协同，
与字限定与同案行为核对
-/
def check_603d82e533de_8 : Rule :=
  ⟨"市人民政府", false, .withParty, "郑州市、开封市、周口市人民政府", "加强", "区域协同"⟩
theorem rule_603d82e533de_8 (e : Evidence) :
    review check_603d82e533de_8 e = .matched ↔ confirmed check_603d82e533de_8 e :=
  matched_iff check_603d82e533de_8 e
example : tests check_603d82e533de_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第十三条（节选）　市人民政府应当与郑州市、开封市、周口市人民政府建立洪涝灾害联合预报、预判、预警、预演、预案机制，
与字限定与同案行为核对
-/
def check_603d82e533de_13 : Rule :=
  ⟨"市人民政府", false, .withParty, "郑州市、开封市、周口市人民政府", "建立", "洪涝灾害联合预报、预判、预警、预演、预案机制"⟩
theorem rule_603d82e533de_13 (e : Evidence) :
    review check_603d82e533de_13 e = .matched ↔ confirmed check_603d82e533de_13 e :=
  matched_iff check_603d82e533de_13 e
example : tests check_603d82e533de_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十七条（节选）　市、县（市）、区文化广电和旅游主管部门应当将技艺代表人作为认定市、县级非物质文化遗产代表性传承人的优先推荐人选。
将字限定与同案行为核对
-/
def check_947351cf4aa2_27 : Rule :=
  ⟨"市、县（市）、区文化广电和旅游主管部门", false, .object, "技艺代表人", "作为", "认定市、县级非物质文化遗产代表性传承人的优先推荐人选"⟩
theorem rule_947351cf4aa2_27 (e : Evidence) :
    review check_947351cf4aa2_27 e = .matched ↔ confirmed check_947351cf4aa2_27 e :=
  matched_iff check_947351cf4aa2_27 e
example : tests check_947351cf4aa2_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
