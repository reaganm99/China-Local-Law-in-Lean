import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四十六条（节选）　常务委员会法制工作委员会可以对具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_2653133ec44d_46 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_2653133ec44d_46 (e : Evidence) :
    review check_2653133ec44d_46 e = .matched ↔ confirmed check_2653133ec44d_46 e :=
  matched_iff check_2653133ec44d_46 e
example : tests check_2653133ec44d_46 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第十五条（节选）　县（区）人民政府应当对重点保护山体开展专项调查，
对字限定与同案行为核对
-/
def check_d4e72af1d765_15 : Rule :=
  ⟨"县（区）人民政府", false, .regarding, "重点保护山体", "开展", "专项调查"⟩
theorem rule_d4e72af1d765_15 (e : Evidence) :
    review check_d4e72af1d765_15 e = .matched ↔ confirmed check_d4e72af1d765_15 e :=
  matched_iff check_d4e72af1d765_15 e
example : tests check_d4e72af1d765_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
