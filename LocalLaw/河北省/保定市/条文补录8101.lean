import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十九条（节选）　管委会应当与金融监管部门、金融机构和企业建立金融风险防范联动机制，
与字限定与同案行为核对
-/
def check_06886133f445_29 : Rule :=
  ⟨"管委会", false, .withParty, "金融监管部门、金融机构和企业", "建立", "金融风险防范联动机制"⟩
theorem rule_06886133f445_29 (e : Evidence) :
    review check_06886133f445_29 e = .matched ↔ confirmed check_06886133f445_29 e :=
  matched_iff check_06886133f445_29 e
example : tests check_06886133f445_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十六条（节选）　机关、企业、事业单位等应当在适宜位置设置接收快件场所。
在字限定与同案行为核对
-/
def check_21a3c99fbc5d_16 : Rule :=
  ⟨"机关、企业、事业单位等", false, .setting, "适宜位置", "设置", "接收快件场所"⟩
theorem rule_21a3c99fbc5d_16 (e : Evidence) :
    review check_21a3c99fbc5d_16 e = .matched ↔ confirmed check_21a3c99fbc5d_16 e :=
  matched_iff check_21a3c99fbc5d_16 e
example : tests check_21a3c99fbc5d_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
