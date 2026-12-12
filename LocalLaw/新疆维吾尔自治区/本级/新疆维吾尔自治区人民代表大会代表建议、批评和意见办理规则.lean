import Std

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-10-05，施行日 2023-10-05
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则»

/- 原文
第七条　代表建议应当实事求是，简明扼要，一事一议，内容明确，做到有情况、有分析、有具体意见。
代表通过代表建议办理系统提交的代表建议，应当由代表本人确认；以书面形式提交的代表建议，应当使用统一印制的代表建议专用纸，并亲笔签名。
-/

/- 提交形式。通过系统提交须代表本人确认，书面提交须使用统一印制专用纸并亲笔签名。 -/
inductive Art7Submission where
  | system (confirmedByRepresentative : Bool)
  | paper (officialPaper handwrittenSignature : Bool)

def art7FormSatisfied : Art7Submission → Bool
  | .system confirmedByRepresentative => confirmedByRepresentative
  | .paper officialPaper handwrittenSignature => officialPaper && handwrittenSignature

theorem art7_paper_requires_signature (officialPaper : Bool) :
    art7FormSatisfied (.paper officialPaper false) = false := by
  cases officialPaper <;> rfl

example : art7FormSatisfied (.system true) = true := by decide
example : art7FormSatisfied (.paper false true) = false := by decide

/- 原文
第十二条　承办单位对代表建议应当及时研究，对不属于本单位职责范围内的，应当在收到之日起七个工作日内，向交办机关说明情况，经同意后退回，不得滞压或者自行转办。
承办单位合并、撤销或者部分职能调整的，由继续行使其工作职权的单位负责。
-/

/- 职责范围外建议的退回程序。承办单位应在收到后七个工作日内向交办机关说明情况，经同意后退回，不得自行转办。 -/
def art12ReturnComplies
    (workdaysToExplain : Nat)
    (explainedToAssigningAuthority consentBeforeReturn returned selfTransferred : Bool) : Bool :=
  decide (workdaysToExplain ≤ 7) && explainedToAssigningAuthority &&
    consentBeforeReturn && returned && !selfTransferred

theorem art12_late_explanation (workdays : Nat) (late : 7 < workdays)
    (explained consent returned selfTransferred : Bool) :
    art12ReturnComplies workdays explained consent returned selfTransferred = false := by
  simp [art12ReturnComplies, Nat.not_le_of_gt late]

example : art12ReturnComplies 7 true true true false = true := by decide
example : art12ReturnComplies 6 true false true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则»
