import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第十条（节选）　旅游景区内的景观、游乐和配套服务设施的布局、造型、色调等应当与景观和环境协调，
与字限定与同案行为核对
-/
def check_1b2cdf90fd3b_10 : Rule :=
  ⟨"旅游景区内的景观、游乐和配套服务设施的布局、造型、色调等", false, .withParty, "景观和环境", "协调", ""⟩
theorem rule_1b2cdf90fd3b_10 (e : Evidence) :
    review check_1b2cdf90fd3b_10 e = .matched ↔ confirmed check_1b2cdf90fd3b_10 e :=
  matched_iff check_1b2cdf90fd3b_10 e
example : tests check_1b2cdf90fd3b_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
