import Std

/- 《浙江省检验机构管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
-/

namespace LocalLaw.«浙江省».«本级».«浙江省检验机构管理条例»

/- 原文
第九条　检验机构符合下列条件的，应当予以计量认证合格：
（一）依法设立的法人组织或者其分支机构；
（二）有规范的名称；
（三）有明确的检验服务项目；
（四）有具备相应专业知识和技能的管理人员、检验人员；
（五）有检验服务活动所必需的场所、工作环境和设施、仪器设备；
（六）有与检验服务活动相适应的管理体系；
（七）法律、行政法规规定的其他条件。
-/

/- 检验机构计量认证条件。以七项条件的合取表示应当予以计量认证合格的条件。 -/
def meetsCertificationConditions (lawfullyEstablished standardName clearServices
    skilledStaff suitableFacilities managementSystem otherConditions : Bool) : Bool :=
  lawfullyEstablished && standardName && clearServices && skilledStaff &&
    suitableFacilities && managementSystem && otherConditions

theorem certificationRequiresManagementSystem (lawfullyEstablished standardName clearServices
    skilledStaff suitableFacilities managementSystem otherConditions : Bool)
    (eligible : meetsCertificationConditions lawfullyEstablished standardName clearServices
      skilledStaff suitableFacilities managementSystem otherConditions = true) :
    managementSystem = true := by
  simp only [meetsCertificationConditions, Bool.and_eq_true] at eligible
  exact eligible.1.2

example : meetsCertificationConditions true true true true true true true = true := by decide
example : meetsCertificationConditions true true true true true false true = false := by decide

/- 原文
第二十三条　检验机构对检验结束后的样品应当按照与委托人的约定处理；未约定的，按照检验机构的规定处理，但不得与国家规定相抵触。
-/

/- 检验结束后样品处理规则来源。有约定时适用约定，无约定时按机构规定处理，并以符合国家规定为限。 -/
inductive SampleDisposalRule where
  | agreement
  | institutional
  | unavailable
  deriving DecidableEq

def sampleDisposalRule (hasAgreement institutionalRuleCompatible : Bool) : SampleDisposalRule :=
  if hasAgreement then .agreement
  else if institutionalRuleCompatible then .institutional
  else .unavailable

theorem conflictingInstitutionalRuleUnavailable :
    sampleDisposalRule false false = .unavailable := by decide

example : sampleDisposalRule false true = .institutional := by decide
example : sampleDisposalRule true false = .agreement := by decide
example : sampleDisposalRule false false ≠ .institutional := by decide

end LocalLaw.«浙江省».«本级».«浙江省检验机构管理条例»
