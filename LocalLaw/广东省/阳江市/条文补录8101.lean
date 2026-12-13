import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以与其他设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_39c4f781ddd1_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会", true, .withParty, "其他设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_39c4f781ddd1_7 (e : Evidence) :
    review check_39c4f781ddd1_7 e = .matched ↔ confirmed check_39c4f781ddd1_7 e :=
  matched_iff check_39c4f781ddd1_7 e
example : tests check_39c4f781ddd1_7 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第六十九条（节选）　常务委员会工作机构可以对地方性法规有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_39c4f781ddd1_69 : Rule :=
  ⟨"常务委员会工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究"⟩
theorem rule_39c4f781ddd1_69 (e : Evidence) :
    review check_39c4f781ddd1_69 e = .matched ↔ confirmed check_39c4f781ddd1_69 e :=
  matched_iff check_39c4f781ddd1_69 e
example : tests check_39c4f781ddd1_69 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
