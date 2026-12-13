import Std

/- 《安阳市城市绿化条例》
安阳市人民代表大会常务委员会 · 索引公布日 2019-01-07，施行日 2019-01-07
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市城市绿化条例»

/- 原文
第二十一条　城市国有土地上的道路防护绿地和居住区以外的公园绿地，建设用地由市人民政府采取划拨方式供应。
工程建设项目规划范围内的道路防护绿地和居住区以外的公园绿地由区人民政府按照市人民政府有关规定，移交园林绿化行政主管部门建设管理。
-/

/- 道路防护绿地及居住区外公园绿地的用地供应、移交和建设管理。以公共绿地种类为共同前提，分别按城市国有土地属性和项目规划范围触发两项职责。 -/
inductive GreenLandKind where
  | roadProtection
  | parkOutsideResidentialArea
  | other

def coveredGreenLand : GreenLandKind → Bool
  | .roadProtection | .parkOutsideResidentialArea => true
  | .other => false

def cityMustSupplyByAllocation (kind : GreenLandKind) (urbanStateOwned : Bool) : Bool :=
  coveredGreenLand kind && urbanStateOwned

def districtMustTransferToLandscapingAuthority
    (kind : GreenLandKind) (inProjectPlan : Bool) : Bool :=
  coveredGreenLand kind && inProjectPlan

theorem bothGreenLandDutiesApply (kind : GreenLandKind)
    (covered : coveredGreenLand kind = true) :
    cityMustSupplyByAllocation kind true = true ∧
      districtMustTransferToLandscapingAuthority kind true = true := by
  simp [cityMustSupplyByAllocation, districtMustTransferToLandscapingAuthority, covered]

example : cityMustSupplyByAllocation .roadProtection true = true := rfl
example : cityMustSupplyByAllocation .parkOutsideResidentialArea false = false := rfl
example : districtMustTransferToLandscapingAuthority .parkOutsideResidentialArea true = true := rfl
example : districtMustTransferToLandscapingAuthority .other true = false := rfl

end LocalLaw.«河南省».«安阳市».«安阳市城市绿化条例»
