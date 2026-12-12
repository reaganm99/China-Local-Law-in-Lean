import Std

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
河北省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定»

/- 原文
第八条　建筑工程开工前，建设单位必须依法办理施工许可，未依法取得施工许可的一律不得开工，法律法规另有规定的除外。行政审批部门、住房城乡建设行政主管部门、城市管理综合行政执法部门应当加强协调联动，确保施工许可与质量安全监督手续同步办理、施工场地基本具备施工条件。
-/

/- 建设单位开工禁令。在建筑工程开工环节，未依法取得施工许可且无法律法规另行规定时不得开工 -/
def startProhibited (lawfulPermit statutoryException : Bool) : Bool :=
  !lawfulPermit && !statutoryException

theorem unlicensedStartProhibited_iff_noException (statutoryException : Bool) :
    startProhibited false statutoryException = true ↔ statutoryException = false := by
  cases statutoryException <;> decide

example : startProhibited false false = true := by decide
example : startProhibited false true = false := by decide
example : startProhibited true false = false := by decide

/- 原文
第十四条　施工总承包企业和直接承包建设单位发包工程的专业承包企业，对所承包工程项目的农民工工资支付负总责，分包企业对所招用农民工的工资支付负直接责任，不得以工程款未到位等为由克扣或者拖欠农民工工资。对克扣或者无故拖欠农民工工资的企业，纳入人力资源社会保障部门的拖欠农民工工资"黑名单"。
-/

/- 承包企业工资支付责任分工。施工总承包企业和直接承包建设单位发包工程的专业承包企业对承包项目负总责，分包企业对其招用的农民工负直接责任 -/
inductive ContractorRole where
  | general | professional | subcontractor

def overallWageResponsibility
    (role : ContractorRole) (ownProject directFromDeveloper : Bool) : Bool :=
  ownProject && (match role with
    | .general => true
    | .professional => directFromDeveloper
    | .subcontractor => false)

def directWageResponsibility (role : ContractorRole) (hiredWorker : Bool) : Bool :=
  match role with
  | .subcontractor => hiredWorker
  | _ => false

theorem professionalOverallResponsibility_iff_directContract (directFromDeveloper : Bool) :
    overallWageResponsibility .professional true directFromDeveloper = true ↔
      directFromDeveloper = true := by
  cases directFromDeveloper <;> decide

example : overallWageResponsibility .general true false = true := by decide
example : overallWageResponsibility .professional true false = false := by decide
example : directWageResponsibility .subcontractor true = true := by decide
example : directWageResponsibility .subcontractor false = false := by decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定»
