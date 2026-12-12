import Std

/- 《南京市公路路政管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
-/

namespace LocalLaw.«江苏省».«南京市».«南京市公路路政管理条例»

/- 原文
第九条　各类管线因突发性故障需要抢修的，在采取必要的安全措施后，可以先行挖掘或者占用公路、公路用地，但必须在二日内到交通等有关部门补办手续。
-/

/- 抢修后补办手续。因突发故障抢修而先行占用或挖掘公路或公路用地的，须在二日内向交通等有关部门补办手续。 -/
def timelyEmergencyFiling (elapsedDays : Nat) (competentDepartment : Bool) : Bool :=
  decide (elapsedDays ≤ 2) && competentDepartment

theorem filingOnSecondDay : timelyEmergencyFiling 2 true = true := by decide

example : timelyEmergencyFiling 1 true = true := by decide
example : timelyEmergencyFiling 3 true = false := by decide
example : timelyEmergencyFiling 2 false = false := by decide

/- 原文
第二十三条　对《中华人民共和国公路管理条例》施行前，在公路两侧建筑控制区内已有的各类建筑，一律不得在原地改建、扩建、重建。
在《中华人民共和国公路管理条例》施行后至本条例施行前，在公路两侧建筑控制区内构筑的各类建筑，应当自行拆除或者迁出。
-/

/- 建筑控制区既有建筑。国家条例施行前已有的建筑禁止原地改建、扩建、重建。国家条例施行后至本条例施行前构筑的建筑须自行拆除或者迁出。 -/
def existingBuildingComplies
    (builtBeforeNationalRule alteredInPlace selfDemolished movedOut : Bool) : Bool :=
  if builtBeforeNationalRule then !alteredInPlace else selfDemolished || movedOut

theorem eitherDispositionSuffices (alteredInPlace : Bool) :
    existingBuildingComplies false alteredInPlace true false = true ∧
    existingBuildingComplies false alteredInPlace false true = true := by
  exact ⟨rfl, rfl⟩

example : existingBuildingComplies true false false false = true := by decide
example : existingBuildingComplies true true false false = false := by decide
example : existingBuildingComplies false false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市公路路政管理条例»
