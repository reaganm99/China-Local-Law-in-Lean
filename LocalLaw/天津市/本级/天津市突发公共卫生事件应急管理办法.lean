import Std

/- 《天津市突发公共卫生事件应急管理办法》
天津市人民代表大会常务委员会 · 索引公布日 2020-05-18，施行日 2020-05-18
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
-/

namespace LocalLaw.«天津市».«天津市突发公共卫生事件应急管理办法»

/- 原文
第十二条　突发公共卫生事件发生后，卫生健康主管部门应当立即组织专家和专业技术机构，对突发公共卫生事件的原因、性质、影响范围、危害程度和发展趋势等进行综合分析、评估，判断突发公共卫生事件的类型，按照国家规定确认突发公共卫生事件级别，并向本级人民政府提出启动突发公共卫生事件应急预案的建议。
在全市范围内或者跨区启动应急预案，由市人民政府决定；在单个区范围内启动应急预案，由区人民政府决定，向市人民政府和市卫生健康主管部门报告后实施。
-/

/- 应急预案启动决定与单区报告程序。全市或跨区由市政府决定，单区由区政府决定并向市政府和市卫生健康主管部门报告后实施 -/
inductive ActivationScope where
  | citywide
  | crossDistrict
  | singleDistrict

def activationProcedureSatisfied (scope : ActivationScope)
    (municipalDecision districtDecision reportedToMunicipality reportedToMunicipalHealth : Bool) :
    Bool :=
  match scope with
  | .citywide | .crossDistrict => municipalDecision
  | .singleDistrict => districtDecision && reportedToMunicipality && reportedToMunicipalHealth

theorem singleDistrictRequiresReportToMunicipalHealthAuthority
    (municipalDecision districtDecision reportedToMunicipality : Bool) :
    activationProcedureSatisfied .singleDistrict municipalDecision districtDecision
      reportedToMunicipality false = false := by
  simp [activationProcedureSatisfied]

example : activationProcedureSatisfied .singleDistrict false true true true = true := by decide
example : activationProcedureSatisfied .singleDistrict false true true false = false := by decide
example : activationProcedureSatisfied .crossDistrict false true true true = false := by decide

end LocalLaw.«天津市».«天津市突发公共卫生事件应急管理办法»
