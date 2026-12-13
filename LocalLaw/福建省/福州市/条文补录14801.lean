import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十一条（节选）　新的一届市人民政府领导人员依法选举产生后，市人民政府市长应当在两个月内提请市人大常委会任命市人民政府秘书长和市人民政府组成部门（工作部门）的主任、局长，
在字限定与同案行为核对
-/
def check_06b594e3f5ab_11 : Rule :=
  ⟨"新的一届市人民政府领导人员依法选举产生后，市人民政府市长", false, .setting, "两个月内", "提请", "市人大常委会任命市人民政府秘书长和市人民政府组成部门（工作部门）的主任、局长"⟩
theorem rule_06b594e3f5ab_11 (e : Evidence) :
    review check_06b594e3f5ab_11 e = .matched ↔ confirmed check_06b594e3f5ab_11 e :=
  matched_iff check_06b594e3f5ab_11 e
example : tests check_06b594e3f5ab_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
