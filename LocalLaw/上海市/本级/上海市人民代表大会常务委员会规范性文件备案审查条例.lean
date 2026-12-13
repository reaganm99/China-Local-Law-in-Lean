import Std

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
-/

namespace LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十一条　规范性文件由下列机关负责报送备案：
（一）市人民政府及其相关工作部门制定的规范性文件，由市人民政府办公厅报送备案；
（二）市监察委员会制定的规范性文件，由监察委员会办公厅报送备案；
（三）市高级人民法院、市人民检察院制定的规范性文件，由市高级人民法院办公室、市人民检察院办公室报送备案；
（四）区人民代表大会及其常务委员会制定的规范性文件，由区人大常委会办公室报送备案。
-/

/- 第十一条，报送备案机关。按文件制定机关确定负责向市人大常委会报送备案的机关。 -/
inductive DocumentMaker where
  | cityGovernment | cityGovernmentDepartment | supervisionCommission
  | highCourt | cityProcuratorate | districtCongress | districtStandingCommittee
  deriving DecidableEq

inductive FilingOffice where
  | cityGovernmentGeneralOffice | supervisionCommissionGeneralOffice
  | highCourtOffice | cityProcuratorateOffice | districtStandingCommitteeOffice
  deriving DecidableEq

def filingOffice : DocumentMaker → FilingOffice
  | .cityGovernment | .cityGovernmentDepartment => .cityGovernmentGeneralOffice
  | .supervisionCommission => .supervisionCommissionGeneralOffice
  | .highCourt => .highCourtOffice
  | .cityProcuratorate => .cityProcuratorateOffice
  | .districtCongress | .districtStandingCommittee => .districtStandingCommitteeOffice

theorem cityGovernmentAndDepartmentsShareFiler :
    filingOffice .cityGovernment = filingOffice .cityGovernmentDepartment := rfl

example : filingOffice .districtCongress = .districtStandingCommitteeOffice := by decide
example : filingOffice .highCourt ≠ .cityProcuratorateOffice := by decide

/- 原文
第十九条　对审查建议进行初步审查研究后，法工委认为需要启动审查程序的，经报秘书长同意按第五条规定的职责分工送有关委员会提出审查研究意见。
-/

/- 第十九条，审查建议的送审程序。初步审查研究完成、法工委认为需启动审查且秘书长同意后，按职责分工送有关委员会。 -/
def referToCommittee (preliminaryReviewComplete initiationNeeded secretaryApproved : Bool) :
    Bool :=
  preliminaryReviewComplete && initiationNeeded && secretaryApproved

theorem secretaryApprovalRequiredForReferral :
    referToCommittee true true false = false := by decide

example : referToCommittee true true true = true := by decide
example : referToCommittee false true true = false := by decide

end LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会规范性文件备案审查条例»
