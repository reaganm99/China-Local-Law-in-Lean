import Std

/- 《山西省保障和促进县域医疗卫生一体化办法》
山西省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
-/

namespace LocalLaw.«山西省».«本级».«山西省保障和促进县域医疗卫生一体化办法»

/- 原文
第二十四条　乡村医生收入由基本公共卫生服务补助、基本药物专项补助、岗位补助以及承担的其他医疗卫生服务相关补助、医疗收入等组成。
省人民政府应当制定乡村医生岗位补助标准，建立乡村医生收入和老年退养村医生活补助定期增长机制。
县（市、区）人民政府在核算乡村医生补助经费时，凡按照服务人口核算的补助经费，服务人口不足800人的，按照800人补助标准核定并补足。
-/

/- 第三款。按服务人口核算的乡村医生补助，以800人为最低核算人数。 -/
def servicePopulationBasis (population : Nat) : Nat :=
  if population < 800 then 800 else population

theorem servicePopulationBasis_eq (population : Nat) :
    (population < 800 → servicePopulationBasis population = 800) ∧
    (800 ≤ population → servicePopulationBasis population = population) := by
  constructor
  · intro h
    simp [servicePopulationBasis, h]
  · intro h
    simp [servicePopulationBasis, Nat.not_lt.mpr h]

example : servicePopulationBasis 799 = 800 := by decide
example : servicePopulationBasis 801 = 801 := by decide

/- 原文
第二十六条　县级医疗集团应当在保证乡镇卫生院服务能力的前提下，在编制总量内对人员实行统一管理、使用和调配，人员编制调整情况应当报县（市、区）机构编制部门备案。
-/

/- 人员统筹及编制调整备案。县级医疗集团在保证乡镇卫生院服务能力并受编制总量约束的条件下统筹人员，编制调整须向县级机构编制部门备案。 -/
def staffCoordinationCompliant (capacityPreserved withinStaffLimit
    staffingChanged filedWithCountyStaffingOffice : Bool) : Bool :=
  capacityPreserved && withinStaffLimit &&
    (!staffingChanged || filedWithCountyStaffingOffice)

theorem staffCoordinationRequirements (capacityPreserved withinStaffLimit
    staffingChanged filedWithCountyStaffingOffice : Bool) :
    staffCoordinationCompliant capacityPreserved withinStaffLimit staffingChanged
      filedWithCountyStaffingOffice = true ↔
    capacityPreserved = true ∧ withinStaffLimit = true ∧
      (staffingChanged = true → filedWithCountyStaffingOffice = true) := by
  cases capacityPreserved <;> cases withinStaffLimit <;> cases staffingChanged <;>
    cases filedWithCountyStaffingOffice <;> decide

example : staffCoordinationCompliant true true true true = true := by decide
example : staffCoordinationCompliant true true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省保障和促进县域医疗卫生一体化办法»
