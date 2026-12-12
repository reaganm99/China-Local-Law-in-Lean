import Std

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2006-01-12，施行日 2006-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第十二条　提倡公共服务行业从业人员使用普通话。其中以普通话为工作语言的直接面向公众服务的从事播音、解说、话务、导游等特定工作的人员应当达到普通话二级水平。
国家行业主管部门对有关公共服务行业从业人员普通话等级标准有规定的，从其规定。
-/

/- 第十二条第二、三句。以普通话为工作语言、直接面向公众服务并从事条文所列等特定工作的公共服务人员应达到二级。国家行业主管部门有等级标准时，适用其规定 -/
inductive PutonghuaStandard where
  | levelTwo
  | nationalIndustryStandard
  deriving DecidableEq

def requiredPublicServicePutonghuaStandard (publicServiceEmployee putonghuaWorkingLanguage
    servesPublicDirectly specifiedWork nationalStandardApplies : Bool) :
    Option PutonghuaStandard :=
  if publicServiceEmployee && nationalStandardApplies then some .nationalIndustryStandard
  else if publicServiceEmployee && putonghuaWorkingLanguage && servesPublicDirectly && specifiedWork
    then some .levelTwo
  else none

theorem nationalIndustryStandardTakesPrecedence (workLang servesPublic specifiedWork : Bool) :
    requiredPublicServicePutonghuaStandard true workLang servesPublic specifiedWork true =
      some .nationalIndustryStandard := rfl

example : requiredPublicServicePutonghuaStandard true true true true false =
    some .levelTwo := by decide
example : requiredPublicServicePutonghuaStandard true true false true false = none := by decide

/- 原文
第二十二条　县级以上地方语言文字工作部门和其他有关部门及其工作人员滥用职权或者不履行监督管理职责的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分。
-/

/- 第二十二条。县级以上地方语言文字工作部门或其他有关部门及其工作人员滥用职权或不履行监督管理职责时，所在单位或上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分 -/
def mustImposeLanguageAdministrationDiscipline (coveredDepartmentOrStaff abuseOfPower
    failureToSupervise directlyResponsible : Bool) : Bool :=
  coveredDepartmentOrStaff && (abuseOfPower || failureToSupervise) && directlyResponsible

theorem disciplineTriggeredByFailureToSupervise (abuseOfPower : Bool) :
    mustImposeLanguageAdministrationDiscipline true abuseOfPower true true = true := by
  cases abuseOfPower <;> decide

example : mustImposeLanguageAdministrationDiscipline true true false true = true := by decide
example : mustImposeLanguageAdministrationDiscipline true true true false = false := by decide
example : mustImposeLanguageAdministrationDiscipline true false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国国家通用语言文字法》办法»
