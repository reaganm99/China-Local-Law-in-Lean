import Std

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
江苏省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-07-29
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人民代表大会代表建议、批评和意见处理办法»

/- 原文
第八条　代表建议、批评和意见应当一事一案，做到有情况、有分析、有具体意见。
-/

/- 代表建议、批评和意见的内容要求。代表建议、批评和意见应一事一案，并具备情况、分析和具体意见。 -/
def submissionMeetsContentRequirements (singleMatter hasFacts hasAnalysis hasSpecificOpinion : Bool) : Bool :=
  singleMatter && hasFacts && hasAnalysis && hasSpecificOpinion

theorem submissionWithoutAnalysisFails (singleMatter hasFacts hasSpecificOpinion : Bool) :
    submissionMeetsContentRequirements singleMatter hasFacts false hasSpecificOpinion = false := by
  simp [submissionMeetsContentRequirements]

example : submissionMeetsContentRequirements true true true true = true := by decide
example : submissionMeetsContentRequirements false true true true = false := by decide

/- 原文
第十八条　承办单位对代表建议、批评和意见，应当按照下列要求办理：
（一）符合法律、法规和政策规定，有条件解决的问题，应当及时解决并明确答复代表；
（二）应当解决但因客观条件限制一时难以解决的问题，应当先向代表如实说明情况，并明确办理时限，采取有效措施，创造条件解决，在妥善解决后再答复代表；
（三）不符合法律、法规和政策规定，确实不能解决的问题，应当向代表说明情况，作出解释。
-/

/- 代表建议、批评和意见的分类办理。分别建模合规且有条件解决、应解决但受客观条件限制、以及不合规且确实不能解决三类案件的答复义务。 -/
inductive HandlingCase where
  | compliantAndFeasible
  | dueButTemporarilyConstrained
  | noncompliantAndUnresolvable

inductive HandlingAction where
  | solvePromptly
  | giveClearReply
  | explainCircumstancesFirst
  | specifyDeadline
  | takeMeasuresToEnableResolution
  | replyAfterResolution
  | explainInability
  deriving DecidableEq

def requiredHandlingActions : HandlingCase → List HandlingAction
  | .compliantAndFeasible => [.solvePromptly, .giveClearReply]
  | .dueButTemporarilyConstrained =>
      [.explainCircumstancesFirst, .specifyDeadline, .takeMeasuresToEnableResolution, .replyAfterResolution]
  | .noncompliantAndUnresolvable => [.explainInability]

theorem constrainedCaseRequiresDeadline :
    HandlingAction.specifyDeadline ∈ requiredHandlingActions .dueButTemporarilyConstrained := by decide

example : HandlingAction.solvePromptly ∈ requiredHandlingActions .compliantAndFeasible := by decide
example : HandlingAction.specifyDeadline ∉ requiredHandlingActions .noncompliantAndUnresolvable := by decide

end LocalLaw.«江苏省».«本级».«江苏省人民代表大会代表建议、批评和意见处理办法»
