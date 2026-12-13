import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第六十条（节选）　常务委员会应当对地方性法规进行定期清理和专项清理，
对字限定与同案行为核对
-/
def check_b1817d99a17d_60 : Rule :=
  ⟨"常务委员会", false, .regarding, "地方性法规", "进行", "定期清理和专项清理"⟩
theorem rule_b1817d99a17d_60 (e : Evidence) :
    review check_b1817d99a17d_60 e = .matched ↔ confirmed check_b1817d99a17d_60 e :=
  matched_iff check_b1817d99a17d_60 e
example : tests check_b1817d99a17d_60 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_b1817d99a17d_63 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_b1817d99a17d_63 (e : Evidence) :
    review check_b1817d99a17d_63 e = .matched ↔ confirmed check_b1817d99a17d_63 e :=
  matched_iff check_b1817d99a17d_63 e
example : tests check_b1817d99a17d_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
