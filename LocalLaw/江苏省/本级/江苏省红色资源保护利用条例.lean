import Std

/- 《江苏省红色资源保护利用条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-01-12，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
-/

namespace LocalLaw.«江苏省».«本级».«江苏省红色资源保护利用条例»

/- 原文
第十二条　红色资源名录实行动态调整。
对已列入名录的红色资源，宣传部门可以根据红色资源保护利用的实际并结合专家意见，提出调整建议，由本级人民政府核定后向社会公布。
对新增的红色资源，依照本条例规定列入红色资源名录。
-/

/- 第二款的在册资源调整。检验以实际和专家意见为依据的调整建议经本级政府核定后的公布流程 -/
def catalogAdjustmentReadyToPublish (listed actualNeeds expertOpinions proposalByPublicityDepartment
    approvedBySameLevelGovernment : Bool) : Bool :=
  listed && actualNeeds && expertOpinions && proposalByPublicityDepartment &&
    approvedBySameLevelGovernment

theorem adjustmentWithoutGovernmentApprovalFails (listed needs opinions proposed : Bool) :
    catalogAdjustmentReadyToPublish listed needs opinions proposed false = false := by
  simp [catalogAdjustmentReadyToPublish]

example : catalogAdjustmentReadyToPublish true true true true true = true := by decide
example : catalogAdjustmentReadyToPublish true true false true true = false := by decide

/- 原文
第三十一条　红色资源主题展览应当以史实为基础，坚持政治性、思想性、艺术性相统一，做到主题突出、导向鲜明、内涵丰富。
红色资源主题展览应当坚持节俭办展、绿色办展，不断丰富陈列展览内容，创新载体形式，运用现代科技手段，增强互动性、体验感。
展览内容和解说词应当准确、完整、权威，按照国家有关规定履行报批或者备案手续。
-/

/- 第三款的展览内容、解说词和手续。合取内容与解说词要求，手续按国家规定选择报批或备案 -/
inductive ExhibitionProcedure where
  | approval
  | filing

def exhibitionThirdParagraphCompliant
    (contentAccurate contentComplete contentAuthoritative scriptAccurate scriptComplete
      scriptAuthoritative : Bool)
    (procedure : ExhibitionProcedure) (approvalCompleted filingCompleted : Bool) : Bool :=
  let procedureCompleted := match procedure with
    | .approval => approvalCompleted
    | .filing => filingCompleted
  contentAccurate && contentComplete && contentAuthoritative && scriptAccurate &&
    scriptComplete && scriptAuthoritative && procedureCompleted

theorem exhibitionWithoutRequiredProcedureFails (procedure : ExhibitionProcedure) :
    exhibitionThirdParagraphCompliant true true true true true true procedure false false =
      false := by
  cases procedure <;> decide

example : exhibitionThirdParagraphCompliant true true true true true true .filing false true =
    true := by decide
example : exhibitionThirdParagraphCompliant true true true true true true .approval false true =
    false := by decide

end LocalLaw.«江苏省».«本级».«江苏省红色资源保护利用条例»
