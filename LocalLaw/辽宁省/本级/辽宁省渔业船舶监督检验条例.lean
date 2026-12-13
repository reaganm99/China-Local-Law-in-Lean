import Std

/- 《辽宁省渔业船舶监督检验条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612859368a1898
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省渔业船舶监督检验条例»

/- 原文
第五条　省、市、县（含县级市、区，下同）渔业行政主管部门主管本行政区域内的渔业船舶监督检验工作；其所属的渔业船舶检验机构是渔业船舶监督检验工作的执行机构。
公安边防、工商行政管理和渔业行政主管部门所属的渔政、渔港监督机构，应根据有关法律法规的规定，依照各自的职责予以协助。
-/

/- 渔业船舶监督检验的主管和执行分工。在本行政区域内，省、市、县渔业行政主管部门主管监督检验，所属渔业船舶检验机构执行监督检验 -/
inductive FisheryOversightActor where
  | fisheryAuthority
  | subordinateInspectionAgency

inductive FisheryOversightRole where
  | supervision
  | execution
  deriving DecidableEq

def fisheryOversightRole (actor : FisheryOversightActor) (inTerritory : Bool) :
    Option FisheryOversightRole :=
  match inTerritory, actor with
  | true, .fisheryAuthority => some .supervision
  | true, .subordinateInspectionAgency => some .execution
  | false, _ => none

theorem subordinateAgencyExecutesWithinTerritory :
    fisheryOversightRole .subordinateInspectionAgency true = some .execution := by
  rfl

example : fisheryOversightRole .fisheryAuthority true = some .supervision := by decide
example : fisheryOversightRole .subordinateInspectionAgency false = none := by decide

/- 原文
第十五条　渔业船舶及船用产品检验收费，按照国家计委、财政部批准的《渔业船舶及船用产品检验计费标准》执行。
-/

/- 渔业船舶及船用产品检验收费执行依据。对渔业船舶或者船用产品的检验收费，执行国家计委和财政部批准的计费标准 -/
inductive FisheryFeeObject where
  | fishingVessel
  | marineProduct
  | other

def usesApprovedInspectionFeeSchedule (object : FisheryFeeObject)
    (isInspectionCharge : Bool) : Bool :=
  match object with
  | .fishingVessel | .marineProduct => isInspectionCharge
  | .other => false

theorem marineProductInspectionFeeUsesApprovedSchedule :
    usesApprovedInspectionFeeSchedule .marineProduct true = true := by
  rfl

example : usesApprovedInspectionFeeSchedule .fishingVessel true = true := by decide
example : usesApprovedInspectionFeeSchedule .fishingVessel false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省渔业船舶监督检验条例»
