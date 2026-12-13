import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第六条（节选）　市人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，应当与政协委员、民主党派、工商联、无党派人士、人民团体和社会组织进行立法协商。
与字限定与同案行为核对
-/
def check_ccda66aa0b63_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，", false, .withParty, "政协委员、民主党派、工商联、无党派人士、人民团体和社会组织", "进行", "立法协商"⟩
theorem rule_ccda66aa0b63_6 (e : Evidence) :
    review check_ccda66aa0b63_6 e = .matched ↔ confirmed check_ccda66aa0b63_6 e :=
  matched_iff check_ccda66aa0b63_6 e
example : tests check_ccda66aa0b63_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第六十六条（节选）　市人民代表大会法制委员会与市人民代表大会常务委员会相关工作机构可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_ccda66aa0b63_66 : Rule :=
  ⟨"市人民代表大会法制委员会与市人民代表大会常务委员会相关工作机构", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_ccda66aa0b63_66 (e : Evidence) :
    review check_ccda66aa0b63_66 e = .matched ↔ confirmed check_ccda66aa0b63_66 e :=
  matched_iff check_ccda66aa0b63_66 e
example : tests check_ccda66aa0b63_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
