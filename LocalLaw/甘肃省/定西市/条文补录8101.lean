import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第六条（节选）　在气象灾害易发区进行重大基础设施建设、公共工程建设，在可行性研究阶段应当对气象灾害风险进行评估。
对字限定与同案行为核对
-/
def check_4ab5d237a6d7_6 : Rule :=
  ⟨"在气象灾害易发区进行重大基础设施建设、公共工程建设，在可行性研究阶段", false, .regarding, "气象灾害风险", "进行", "评估"⟩
theorem rule_4ab5d237a6d7_6 (e : Evidence) :
    review check_4ab5d237a6d7_6 e = .matched ↔ confirmed check_4ab5d237a6d7_6 e :=
  matched_iff check_4ab5d237a6d7_6 e
example : tests check_4ab5d237a6d7_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第八条（节选）　建设单位在交付住宅时，应当向业主提供房屋使用说明书，
向字限定与同案行为核对
-/
def check_a5538cdc7801_8 : Rule :=
  ⟨"建设单位在交付住宅时，", false, .toward, "业主", "提供", "房屋使用说明书"⟩
theorem rule_a5538cdc7801_8 (e : Evidence) :
    review check_a5538cdc7801_8 e = .matched ↔ confirmed check_a5538cdc7801_8 e :=
  matched_iff check_a5538cdc7801_8 e
example : tests check_a5538cdc7801_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
