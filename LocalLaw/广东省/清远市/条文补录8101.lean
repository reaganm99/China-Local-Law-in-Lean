import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十四条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构应当对立法建议项目进行初步审查，
对字限定与同案行为核对
-/
def check_90a8829823c6_14 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会有关工作机构", false, .regarding, "立法建议项目", "进行", "初步审查"⟩
theorem rule_90a8829823c6_14 (e : Evidence) :
    review check_90a8829823c6_14 e = .matched ↔ confirmed check_90a8829823c6_14 e :=
  matched_iff check_90a8829823c6_14 e
example : tests check_90a8829823c6_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七十六条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题的法律询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_90a8829823c6_76 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关具体问题的法律询问", "进行", "研究予以答复"⟩
theorem rule_90a8829823c6_76 (e : Evidence) :
    review check_90a8829823c6_76 e = .matched ↔ confirmed check_90a8829823c6_76 e :=
  matched_iff check_90a8829823c6_76 e
example : tests check_90a8829823c6_76 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
