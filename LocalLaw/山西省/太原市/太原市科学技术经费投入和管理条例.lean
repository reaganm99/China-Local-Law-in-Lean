import Std

/- 《太原市科学技术经费投入和管理条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612871f3143000
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
-/

namespace LocalLaw.«山西省».«太原市».«太原市科学技术经费投入和管理条例»

/- 原文
第十六条　企业每年应当从销售收入总额中提取一定比例的经费用于技术开发。科技型企业和高新技术企业提取的比例应当不低于3％，其他企业不低于1％。
企业的技术开发费用可按实际发生额计入成本。
-/

/- 企业年度技术开发经费提取。科技型企业和高新技术企业的提取下限为销售收入总额的百分之三，其他企业为百分之一。 -/
def annualDevelopmentAllocation (technologyEnterprise highTechEnterprise : Bool)
    (sales allocation : Nat) : Prop :=
  (if technologyEnterprise || highTechEnterprise then 3 else 1) * sales ≤
    100 * allocation

theorem designatedEnterpriseMeetsMinimumAtThreePercent
    (technologyEnterprise highTechEnterprise : Bool) (sales allocation : Nat)
    (designated : (technologyEnterprise || highTechEnterprise) = true)
    (exactAllocation : 100 * allocation = 3 * sales) :
    annualDevelopmentAllocation technologyEnterprise highTechEnterprise sales allocation := by
  simp [annualDevelopmentAllocation, designated, exactAllocation]

example : annualDevelopmentAllocation false true 100 3 := by
  unfold annualDevelopmentAllocation
  decide

example : ¬ annualDevelopmentAllocation true false 100 2 := by
  unfold annualDevelopmentAllocation
  decide

example : annualDevelopmentAllocation false false 100 1 := by
  unfold annualDevelopmentAllocation
  decide

/- 原文
第十八条　技术进步先进企业和高新技术企业的固定资产折旧率可按10－20％执行。
技术开发型科研机构应当提取固定资产折旧费，扩大科技经费积累。
-/

/- 指定企业的固定资产折旧率。技术进步先进企业和高新技术企业可以在百分之十至百分之二十的区间执行固定资产折旧率。 -/
def eligibleDepreciationRate (advancedEnterprise highTechEnterprise : Bool)
    (rateBasisPoints : Nat) : Prop :=
  (advancedEnterprise || highTechEnterprise) = true ∧
    1000 ≤ rateBasisPoints ∧ rateBasisPoints ≤ 2000

theorem depreciationRangeIncludesEndpoints (advancedEnterprise highTechEnterprise : Bool)
    (eligible : (advancedEnterprise || highTechEnterprise) = true) :
    eligibleDepreciationRate advancedEnterprise highTechEnterprise 1000 ∧
      eligibleDepreciationRate advancedEnterprise highTechEnterprise 2000 :=
  ⟨⟨eligible, by decide, by decide⟩, ⟨eligible, by decide, by decide⟩⟩

example : eligibleDepreciationRate true false 1500 := by
  unfold eligibleDepreciationRate
  decide

example : ¬ eligibleDepreciationRate false true 2001 := by
  unfold eligibleDepreciationRate
  decide

example : ¬ eligibleDepreciationRate false false 1500 := by
  unfold eligibleDepreciationRate
  decide

end LocalLaw.«山西省».«太原市».«太原市科学技术经费投入和管理条例»
