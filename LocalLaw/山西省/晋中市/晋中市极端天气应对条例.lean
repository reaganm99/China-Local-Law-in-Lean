import Std

/- 《晋中市极端天气应对条例》
晋中市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市极端天气应对条例»

/- 原文
第八条　市、县（市、区）人民政府应当组织气象主管机构和行业主管部门按照国家标准，结合地理位置、气候特点、行业特性，确定极端天气应对重点单位并定期更新。
重点单位的确定范围主要包括：
（一）托幼机构、学校、医院、社会福利机构、大型商场、体育场馆、图书馆、车站等人员密集场所运营、管理单位；
（二）公路、铁路、城乡公共交通、地下空间等运营、管理单位；
（三）粮食储备、电力、供气、供热、供（排）水、污水处理、通信、广播、电视等对民生有重大影响的生产、运营、管理单位；
（四）易燃易爆、有毒有害、放射性物品的生产、储存、经营单位；
（五）煤矿和非煤矿山企业；
（六）A级旅游景区、博物馆、文物保护单位、古树名木保护责任单位；
（七）其他可能因极端天气造成较大人员伤亡、经济损失的单位。
-/

/- 第一款的确定和更新程序。市、县（市、区）政府组织气象主管机构及行业主管部门，按国家标准并结合地理位置、气候特点、行业特性确定重点单位，并定期更新 -/
def designationProcedure (meteorologicalDepartment industryDepartment nationalStandards
    geography climate industryFactors regularUpdates : Bool) : Bool :=
  meteorologicalDepartment && industryDepartment && nationalStandards &&
    geography && climate && industryFactors && regularUpdates

theorem designationMissingIndustryFactors (weatherOffice industryOffice standards geography climate updates : Bool) :
    designationProcedure weatherOffice industryOffice standards geography climate false updates = false := by
  simp [designationProcedure]

example : designationProcedure true true true true true true true = true := by decide
example : designationProcedure true true true true true true false = false := by decide

/- 原文
第十七条　暴雨、暴雪、大风、雷暴大风、冰雹红色预警信号生效期间，托幼机构、中小学校、城乡公共交通、旅游景区可以主动采取临时停课、停运、停业措施，并立即向其主管部门报备。
-/

/- 临时停课、停运、停业与报备。所列五类红色预警信号生效期间，所列单位可以主动采取对应的临时措施；采取措施即须立即向主管部门报备 -/
inductive WarningKind where
  | rainstorm | snowstorm | highWind | thunderstormWind | hail | other

inductive Institution where
  | childcare | school | publicTransit | touristSite | other

inductive TemporaryMeasure where
  | suspendClasses | suspendService | closeBusiness

def coveredWarning : WarningKind → Bool
  | .other => false
  | _ => true

def matchesInstitution : Institution → TemporaryMeasure → Bool
  | .childcare, .suspendClasses => true
  | .school, .suspendClasses => true
  | .publicTransit, .suspendService => true
  | .touristSite, .closeBusiness => true
  | _, _ => false

def permittedVoluntaryMeasure (kind : WarningKind) (red inEffect : Bool)
    (institution : Institution) (measure : TemporaryMeasure) : Bool :=
  coveredWarning kind && red && inEffect && matchesInstitution institution measure

def compliantVoluntaryMeasure (kind : WarningKind) (red inEffect : Bool)
    (institution : Institution) (measure : TemporaryMeasure) (immediatelyReported : Bool) : Bool :=
  permittedVoluntaryMeasure kind red inEffect institution measure && immediatelyReported

theorem schoolClosureRequiresImmediateReporting (kind : WarningKind)
    (red inEffect immediatelyReported : Bool)
    (compliant : compliantVoluntaryMeasure kind red inEffect .school .suspendClasses immediatelyReported = true) :
    immediatelyReported = true := by
  exact (Bool.and_eq_true_iff.mp compliant).2

example : compliantVoluntaryMeasure .hail true true .school .suspendClasses true = true := by decide
example : compliantVoluntaryMeasure .hail true true .school .suspendClasses false = false := by decide
example : permittedVoluntaryMeasure .hail true false .school .suspendClasses = false := by decide
example : permittedVoluntaryMeasure .hail true true .publicTransit .closeBusiness = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市极端天气应对条例»
