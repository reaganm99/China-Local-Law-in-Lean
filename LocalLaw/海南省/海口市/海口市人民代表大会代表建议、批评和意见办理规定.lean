import Std

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
海口市人民代表大会常务委员会 · 索引公布日 2025-08-12，施行日 2025-08-12
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
-/

namespace LocalLaw.«海南省».«海口市».«海口市人民代表大会代表建议、批评和意见办理规定»

/- 原文
第十八条　承办单位对代表建议、批评和意见办理的书面答复，经单位主要负责人签发并加盖公章后，送交代表，抄送市人大常委会代表工作机构。市人民政府所属工作部门和直属机构的答复意见同时抄送市人民政府办公室。
-/

/- 书面答复签发及送抄。书面答复须主要负责人签发并盖章，送交代表、抄送常委会代表工作机构；市政府工作部门、直属机构还须抄送市政府办公室。 -/
def delegateReplyCompliance (governmentDepartment signed sealed delivered copiedCongress copiedGovernment : Bool) : Bool :=
  signed && sealed && delivered && copiedCongress && (!governmentDepartment || copiedGovernment)
theorem governmentDepartmentReplyRequirements (signed sealed delivered copiedCongress copiedGovernment : Bool) :
    delegateReplyCompliance true signed sealed delivered copiedCongress copiedGovernment = true ↔
    signed = true ∧ sealed = true ∧ delivered = true ∧ copiedCongress = true ∧ copiedGovernment = true := by
  simp [delegateReplyCompliance, Bool.and_eq_true, and_assoc]
example : delegateReplyCompliance true true true true true true = true := by decide
example : delegateReplyCompliance true true true true true false = false := by decide
example : delegateReplyCompliance false true true true true false = true := by decide

end LocalLaw.«海南省».«海口市».«海口市人民代表大会代表建议、批评和意见办理规定»
