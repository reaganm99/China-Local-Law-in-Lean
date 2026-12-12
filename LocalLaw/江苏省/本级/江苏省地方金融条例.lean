import Std

/- 《江苏省地方金融条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
-/

namespace LocalLaw.«江苏省».«本级».«江苏省地方金融条例»

/- 原文
第十二条　地方金融组织发生下列事项，应当向地方金融监督管理部门备案：
（一）设立分支机构；
（二）合并、分立；
（三）变更名称、经营范围、营业区域、住所、注册资本；
（四）变更法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员；
（五）国家和省规定应当备案的其他重大事项。
对前款规定的事项，国家规定需要审批或者对备案另有规定的，依照其规定。
-/

/- 地方金融组织发生事项的备案。列举五类应备案事项。国家规定需要审批或对备案另有规定时，依照国家规定。 -/
def ordinaryEventFiling (branch mergerOrDivision registrationChange governanceChange otherPrescribedEvent
    nationalApprovalRequired nationalFilingRuleDiffers : Bool) : Bool :=
  (branch || mergerOrDivision || registrationChange || governanceChange || otherPrescribedEvent) &&
    !nationalApprovalRequired && !nationalFilingRuleDiffers

theorem ordinary_event_filing_conditions
    (branch mergerOrDivision registrationChange governanceChange otherPrescribedEvent
      nationalApprovalRequired nationalFilingRuleDiffers : Bool) :
    ordinaryEventFiling branch mergerOrDivision registrationChange governanceChange otherPrescribedEvent
      nationalApprovalRequired nationalFilingRuleDiffers = true ↔
      (branch = true ∨ mergerOrDivision = true ∨ registrationChange = true ∨
        governanceChange = true ∨ otherPrescribedEvent = true) ∧
      nationalApprovalRequired = false ∧ nationalFilingRuleDiffers = false := by
  simp [ordinaryEventFiling, Bool.and_eq_true, Bool.or_eq_true, or_assoc, and_assoc]

example : ordinaryEventFiling false true false false false false false = true := by decide
example : ordinaryEventFiling false true false false false true false = false := by decide
example : ordinaryEventFiling true false false false false false true = false := by decide

/- 原文
第十三条　地方金融组织依法开展的下列业务，应当向地方金融监督管理部门备案：
（一）国务院金融管理部门监督管理的金融业务；
（二）网信部门监督管理的金融信息服务业务；
（三）国家和省规定应当备案的其他业务。
-/

/- 地方金融组织依法开展业务的备案。国务院金融管理部门监管的金融业务、网信部门监管的金融信息服务业务以及国家和省规定应备案的其他业务，应向地方金融监督管理部门备案。 -/
def businessFiling (lawfullyConducted nationalFinancialBusiness internetFinanceInformationService
    otherPrescribedBusiness : Bool) : Bool :=
  lawfullyConducted && (nationalFinancialBusiness || internetFinanceInformationService || otherPrescribedBusiness)

theorem business_filing_conditions
    (lawfullyConducted nationalFinancialBusiness internetFinanceInformationService otherPrescribedBusiness : Bool) :
    businessFiling lawfullyConducted nationalFinancialBusiness internetFinanceInformationService
      otherPrescribedBusiness = true ↔
      lawfullyConducted = true ∧ (nationalFinancialBusiness = true ∨
        internetFinanceInformationService = true ∨ otherPrescribedBusiness = true) := by
  simp [businessFiling, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : businessFiling true false true false = true := by decide
example : businessFiling true false false false = false := by decide
example : businessFiling false true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省地方金融条例»
