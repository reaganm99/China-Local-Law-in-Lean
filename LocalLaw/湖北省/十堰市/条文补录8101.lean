import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第二十九条（节选）　广告行业组织应当将会员单位发布公益广告情况纳入行业自律考评。
将字限定与同案行为核对
-/
def check_cc817380cd62_29 : Rule :=
  ⟨"广告行业组织", false, .object, "会员单位发布公益广告情况", "纳入", "行业自律考评"⟩
theorem rule_cc817380cd62_29 (e : Evidence) :
    review check_cc817380cd62_29 e = .matched ↔ confirmed check_cc817380cd62_29 e :=
  matched_iff check_cc817380cd62_29 e
example : tests check_cc817380cd62_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
