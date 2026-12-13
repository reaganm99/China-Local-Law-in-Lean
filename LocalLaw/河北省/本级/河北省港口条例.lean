import Std

/- 《河北省港口条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
-/

namespace LocalLaw.«河北省».«本级».«河北省港口条例»

/- 原文
第十八条　获准使用港口岸线的建设项目，应当在取得岸线批准文件之日起三年内开工建设。逾期未开工建设，批准文件失效。
批准文件失效后，如继续建设该项目需要使用港口岸线，应当重新办理港口岸线使用审批手续。
-/

/- 批准文件失效后重新申请。获准使用港口岸线的建设项目逾三年未开工，批准文件失效；失效后继续建设且仍需使用港口岸线的，应重新办理审批 -/
def shorelineApprovalExpired (threeYearPeriodElapsed startedWithinPeriod : Bool) : Bool :=
  threeYearPeriodElapsed && !startedWithinPeriod

def mustReapplyForShorelineUse
    (threeYearPeriodElapsed startedWithinPeriod continuesProject needsShoreline : Bool) : Bool :=
  shorelineApprovalExpired threeYearPeriodElapsed startedWithinPeriod &&
    continuesProject && needsShoreline

theorem reapprovalRequiredForContinuedShorelineUse :
    mustReapplyForShorelineUse true false true true = true := by decide

example : mustReapplyForShorelineUse true true true true = false := by decide
example : mustReapplyForShorelineUse true false true false = false := by decide
example : mustReapplyForShorelineUse false false true true = false := by decide

/- 原文
第二十六条　省人民政府交通运输主管部门依法对港口工程建设项目的招标投标工作进行监督管理。
港口工程建设项目法人应当根据招标投标工作进度，依法将资格预审文件、招标文件、资格审查结果和评标结果报国务院交通运输主管部门或者省人民政府交通运输主管部门备案。
-/

/- 港口工程招标投标备案材料及机关。项目法人按进度将资格预审文件、招标文件、资格审查结果和评标结果报国务院交通运输主管部门或者省人民政府交通运输主管部门备案 -/
inductive FilingAuthority where
  | stateCouncilTransport
  | provincialTransport
  | other

def biddingFilingMeetsRequirements (authority : FilingAuthority)
    (prequalificationFiled biddingDocumentsFiled qualificationResultsFiled
      evaluationResultsFiled : Bool) : Bool :=
  let listedAuthority := match authority with
    | .stateCouncilTransport | .provincialTransport => true
    | .other => false
  listedAuthority && prequalificationFiled && biddingDocumentsFiled &&
    qualificationResultsFiled && evaluationResultsFiled

theorem filingAcceptedAtEitherListedAuthority :
    biddingFilingMeetsRequirements .stateCouncilTransport true true true true = true ∧
    biddingFilingMeetsRequirements .provincialTransport true true true true = true := by decide

example : biddingFilingMeetsRequirements .other true true true true = false := by decide
example : biddingFilingMeetsRequirements .provincialTransport true true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省港口条例»
