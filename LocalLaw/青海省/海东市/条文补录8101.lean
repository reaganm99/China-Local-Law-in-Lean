import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第四十九条（节选）　常务委员会法制工作委员会可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_64a97f9c26ef_49 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_64a97f9c26ef_49 (e : Evidence) :
    review check_64a97f9c26ef_49 e = .matched ↔ confirmed check_64a97f9c26ef_49 e :=
  matched_iff check_64a97f9c26ef_49 e
example : tests check_64a97f9c26ef_49 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_64a97f9c26ef_58 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市、自治州的人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_64a97f9c26ef_58 (e : Evidence) :
    review check_64a97f9c26ef_58 e = .matched ↔ confirmed check_64a97f9c26ef_58 e :=
  matched_iff check_64a97f9c26ef_58 e
example : tests check_64a97f9c26ef_58 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
