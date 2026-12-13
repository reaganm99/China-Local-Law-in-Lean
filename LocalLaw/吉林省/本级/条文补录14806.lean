import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十一条（节选）　发包方将农村土地发包给本集体经济组织以外的单位或者个人承包，应当对承包方的资信情况和经营能力进行审查，
对字限定与同案行为核对
-/
def check_a225ee1f527c_31 : Rule :=
  ⟨"发包方将农村土地发包给本集体经济组织以外的单位或者个人承包，", false, .regarding, "承包方的资信情况和经营能力", "进行", "审查"⟩
theorem rule_a225ee1f527c_31 (e : Evidence) :
    review check_a225ee1f527c_31 e = .matched ↔ confirmed check_a225ee1f527c_31 e :=
  matched_iff check_a225ee1f527c_31 e
example : tests check_a225ee1f527c_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
