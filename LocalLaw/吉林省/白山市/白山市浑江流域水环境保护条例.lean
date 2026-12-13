import Std

/- 《白山市浑江流域水环境保护条例》
白山市人民代表大会常务委员会 · 索引公布日 2021-05-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
-/

namespace LocalLaw.«吉林省».«白山市».«白山市浑江流域水环境保护条例»

/- 原文
第十四条　生态环境主管部门和其他承担水环境保护监督管理职责的部门，应当通过公共信息平台公开下列信息，为公众参与监督水环境状况提供便利：
（一）重点排污单位名录；
（二）水环境质量；
（三）重点排污单位的自行监测情况和执法监督情况；
（四）重点水污染物的种类、排放控制和削减情况；
（五）突发水环境事件及应对情况；
（六）水环境行政许可、行政处罚情况；
（七）入河排污口位置信息；
（八）其他依法应当公开的水环境信息。
-/

/- 水环境信息公开。生态环境主管部门及其他承担水环境保护监督管理职责的部门通过公共信息平台公开重点排污单位名录和水环境质量 -/
structure WaterAuthority where
  ecologyDepartment : Bool
  otherWaterSupervisor : Bool

inductive WaterInformation where
  | keyDischargers | waterQuality

def platformPublication (office : WaterAuthority) (_item : WaterInformation) : Bool :=
  office.ecologyDepartment || office.otherWaterSupervisor

theorem listedWaterInformationDisclosure (office : WaterAuthority)
    (h : office.ecologyDepartment = true ∨ office.otherWaterSupervisor = true) :
    platformPublication office .keyDischargers = true ∧
    platformPublication office .waterQuality = true := by
  rcases h with h | h <;> simp [platformPublication, h]

example : platformPublication ⟨false, true⟩ .waterQuality = true := by decide
example : platformPublication ⟨false, false⟩ .keyDischargers = false := by decide

/- 原文
第三十三条　违反本条例规定的行为，法律法规已有规定的，从其规定。 
-/

/- 违反本条例行为的处理依据。违反本条例的行为已有法律法规规定时，从其规定 -/
def applyExistingLaw (violatesOrdinance existingProvision : Bool) : Bool :=
  violatesOrdinance && existingProvision

theorem existingLawReferral (violatesOrdinance existingProvision : Bool)
    (violation : violatesOrdinance = true) (existing : existingProvision = true) :
    applyExistingLaw violatesOrdinance existingProvision = true := by
  simp [applyExistingLaw, violation, existing]

example : applyExistingLaw true true = true := by decide
example : applyExistingLaw true false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市浑江流域水环境保护条例»
