import Std

/- 《太原市人民防空工程管理条例》
太原市人民代表大会常务委员会 · 施行日 2011-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
-/

namespace LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例»

/- 原文
第十一条　对应当修建防空地下室的工程项目，建设单位未提供人民防空主管部门核发的人民防空工程建设审查批准书；对经批准不修建防空地下室的工程项目，建设单位未提供人民防空主管部门发给的批准文件和足额缴纳易地建设费凭证的，规划部门不得发给建设工程规划许可证，住建部门不得发给建设工程施工许可证，消防部门不得办理相关手续，建设单位不得擅自开工。
-/

/- 建设项目审批材料。须修建与获准不修建的项目适用不同材料要求。 -/
inductive ProjectApprovalStatus where
  | requiredConstruction
  | approvedExemption

def projectApprovalDocumentsComplete (status : ProjectApprovalStatus)
    (constructionApproval exemptionApproval fullPaymentReceipt : Bool) : Bool :=
  match status with
  | .requiredConstruction => constructionApproval
  | .approvedExemption => exemptionApproval && fullPaymentReceipt

theorem approvalDocumentsByProjectStatus (constructionApproval exemptionApproval fullPaymentReceipt : Bool) :
    projectApprovalDocumentsComplete .requiredConstruction constructionApproval exemptionApproval fullPaymentReceipt = constructionApproval ∧
    projectApprovalDocumentsComplete .approvedExemption constructionApproval exemptionApproval fullPaymentReceipt = (exemptionApproval && fullPaymentReceipt) := by
  exact ⟨rfl, rfl⟩

example : projectApprovalDocumentsComplete .requiredConstruction true false false = true := by decide
example : projectApprovalDocumentsComplete .requiredConstruction false true true = false := by decide
example : projectApprovalDocumentsComplete .approvedExemption false true true = true := by decide
example : projectApprovalDocumentsComplete .approvedExemption true true false = false := by decide

/- 原文
第十二条　建设项目竣工后，建设单位应当持建设工程竣工验收报告、建设工程档案认可文件等材料及时报请人民防空主管部门进行人民防空工程专项验收。经验收合格的，人民防空主管部门发给人民防空工程认可书。验收不合格且无法补救的，建设单位应当补建，不能补建的，应当足额缴纳易地建设费。
未取得人民防空工程认可书或者足额缴纳易地建设费凭证的，住建部门不得办理建设项目竣工备案手续，房产部门不得办理房屋所有权证书。
-/

/- 竣工备案及房屋权证的凭证。单独建模竣工备案及房屋所有权证书的凭证要求。 -/
def completionRecordEvidence (recognitionLetter fullPaymentReceipt : Bool) : Bool :=
  recognitionLetter || fullPaymentReceipt

theorem completionRecordRequiresEvidence (recognitionLetter fullPaymentReceipt : Bool) :
    completionRecordEvidence recognitionLetter fullPaymentReceipt = true ↔
      recognitionLetter = true ∨ fullPaymentReceipt = true := by
  cases recognitionLetter <;> cases fullPaymentReceipt <;> decide

example : completionRecordEvidence true false = true := by decide
example : completionRecordEvidence false true = true := by decide
example : completionRecordEvidence false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市人民防空工程管理条例»
