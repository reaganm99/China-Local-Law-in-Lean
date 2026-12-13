import Std

/- 《临沂市法治乡村条例》
临沂市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市法治乡村条例»

/- 原文
第十条　市、县（区）人民政府有关部门和乡镇人民政府、街道办事处应当落实"谁执法谁普法"的普法责任制，制定普法责任清单，结合工作职能和特点，通过以案普法、以案释法和案例指导等方式，宣传与农民生产生活密切相关的法律、法规。
-/

/- 普法责任制和责任清单。市、县（区）政府有关部门、乡镇政府和街道办事处应落实谁执法谁普法责任制并制定普法责任清单 -/
def fulfillsLegalEducationResponsibility (responsibilitySystemImplemented listPrepared : Bool) : Bool :=
  responsibilitySystemImplemented && listPrepared

theorem responsibilityListRequired :
    fulfillsLegalEducationResponsibility true false = false := by decide

example : fulfillsLegalEducationResponsibility true true = true := by decide
example : fulfillsLegalEducationResponsibility false true = false := by decide

/- 原文
第四十五条　市、县（区）人民政府公安机关应当深化农村警务建设，开展农村治安防范工作指导，排查整治农村治安、交通安全隐患，防范和打击违法犯罪。
-/

/- 农村交通安全隐患。市、县（区）人民政府公安机关应排查整治农村交通安全隐患 -/
def meetsRuralTrafficHazardDuty (trafficHazardsChecked trafficHazardsRemediated : Bool) : Bool :=
  trafficHazardsChecked && trafficHazardsRemediated

theorem trafficHazardRemediationRequired :
    meetsRuralTrafficHazardDuty true false = false := by decide

example : meetsRuralTrafficHazardDuty true true = true := by decide
example : meetsRuralTrafficHazardDuty false true = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市法治乡村条例»
