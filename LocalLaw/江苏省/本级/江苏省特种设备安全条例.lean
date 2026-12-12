import Std

/- 《江苏省特种设备安全条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
-/

namespace LocalLaw.«江苏省».«本级».«江苏省特种设备安全条例»

/- 原文
第十二条　进口特种设备的采购者应当在签订采购合同前，告知进口地设区的市特种设备安全监督管理部门。特种设备安全监督管理部门应当提供政策咨询和风险警示。
-/

/- 进口采购者的签约前告知。进口特种设备的采购者应在签约前告知进口地设区的市特种设备安全监督管理部门 -/
def importNoticeSatisfied (notifiedImportCityDepartment beforeSigning : Bool) : Bool :=
  notifiedImportCityDepartment && beforeSigning

theorem notice_after_contract_is_insufficient (notifiedImportCityDepartment : Bool) :
    importNoticeSatisfied notifiedImportCityDepartment false = false := by
  simp [importNoticeSatisfied]

example : importNoticeSatisfied true true = true := by decide
example : importNoticeSatisfied false true = false := by decide

/- 原文
第二十五条　在本省销售境外制造的电梯，制造单位没有在境内设立直销机构的，应当明确在境内注册的代理商，由代理商承担法律、法规规定的制造单位的安全责任。
-/

/- 境外制造电梯的省内销售代理。在江苏出售境外制造的电梯且制造单位未在境内设立直销机构时，应明确境内注册代理商，由代理商承担法律法规规定的制造单位责任 -/
def domesticAgencyRequirementSatisfied
    (provincialSale foreignManufacture domesticDirectSales identifiedDomesticAgent : Bool) :
    Bool :=
  !(provincialSale && foreignManufacture && !domesticDirectSales) || identifiedDomesticAgent

theorem unregistered_agent_fails_requirement :
    domesticAgencyRequirementSatisfied true true false false = false := by decide

example : domesticAgencyRequirementSatisfied true true false true = true := by decide
example : domesticAgencyRequirementSatisfied true true true false = true := by decide
example : domesticAgencyRequirementSatisfied true false false false = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省特种设备安全条例»
