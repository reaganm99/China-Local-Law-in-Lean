import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第十六条（节选）　在尊重农村村民意愿和符合规划的前提下，村集体经济组织可以将退回的宅基地优先用于保障本村宅基地需求、村庄建设和乡村产业发展。
将字限定与同案行为核对
-/
def check_b7005fb61a04_16 : Rule :=
  ⟨"在尊重农村村民意愿和符合规划的前提下，村集体经济组织", true, .object, "退回的宅基地优先", "用于", "保障本村宅基地需求、村庄建设和乡村产业发展"⟩
theorem rule_b7005fb61a04_16 (e : Evidence) :
    review check_b7005fb61a04_16 e = .matched ↔ confirmed check_b7005fb61a04_16 e :=
  matched_iff check_b7005fb61a04_16 e
example : tests check_b7005fb61a04_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第二十九条（节选）　县（市、区）住房和城乡建设主管部门应当对农村建筑工匠免费提供专业技能、安全知识等培训，
对字限定与同案行为核对
-/
def check_b7005fb61a04_29 : Rule :=
  ⟨"县（市、区）住房和城乡建设主管部门", false, .regarding, "农村建筑工匠免费", "提供", "专业技能、安全知识等培训"⟩
theorem rule_b7005fb61a04_29 (e : Evidence) :
    review check_b7005fb61a04_29 e = .matched ↔ confirmed check_b7005fb61a04_29 e :=
  matched_iff check_b7005fb61a04_29 e
example : tests check_b7005fb61a04_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第二十四条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_d830d133f043_24 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_d830d133f043_24 (e : Evidence) :
    review check_d830d133f043_24 e = .matched ↔ confirmed check_d830d133f043_24 e :=
  matched_iff check_d830d133f043_24 e
example : tests check_d830d133f043_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
