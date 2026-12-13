import Std

/- 《大同市建筑节能条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
-/

namespace LocalLaw.«山西省».«大同市».«大同市建筑节能条例»

/- 原文
第十三条　新建建筑工程项目，立项报告或者可行性研究报告中无建筑节能专题论证内容的，发展改革部门不予立项。
规划和自然资源主管部门在下达建设工程规划设计条件时应当有建筑节能方面的明确要求。
-/

/- 新建建筑工程项目立项。对新建建筑工程项目，适用的立项报告或者可行性研究报告缺少建筑节能专题论证时，发展改革部门不予立项。 -/
def blocksProjectInitiation (newBuildingProject hasEnergyAnalysis : Bool) : Bool :=
  newBuildingProject && !hasEnergyAnalysis

theorem missing_energy_analysis_blocks_new_project (newBuildingProject hasEnergyAnalysis : Bool) :
    blocksProjectInitiation newBuildingProject hasEnergyAnalysis = true ↔
      newBuildingProject = true ∧ hasEnergyAnalysis = false := by
  cases newBuildingProject <;> cases hasEnergyAnalysis <;> decide

example : blocksProjectInitiation true false = true := by decide
example : blocksProjectInitiation true true = false := by decide
example : blocksProjectInitiation false false = false := by decide

/- 原文
第二十八条　既有建筑节能改造应当将国家机关办公建筑、政府投资和以政府投资为主的大型公共建筑作为重点。
前款规定以外的其他公共建筑和居住建筑的建筑节能改造应当尊重所有权人的意愿，逐步实施。
既有建筑节能改造费用按照国家有关规定予以保障。
鼓励社会资金投资既有建筑节能改造。
-/

/- 既有建筑节能改造的重点范围。重点对象为国家机关办公建筑，以及政府投资或以政府投资为主的大型公共建筑。投资标志表示属于条文所述两类政府投资之一。 -/
def isRetrofitPriority (stateOffice largePublicBuilding qualifyingGovernmentFunding : Bool) : Bool :=
  stateOffice || (largePublicBuilding && qualifyingGovernmentFunding)

theorem priority_requires_office_or_funded_large_public_building
    (stateOffice largePublicBuilding qualifyingGovernmentFunding : Bool) :
    isRetrofitPriority stateOffice largePublicBuilding qualifyingGovernmentFunding = true ↔
      stateOffice = true ∨ (largePublicBuilding = true ∧ qualifyingGovernmentFunding = true) := by
  cases stateOffice <;> cases largePublicBuilding <;> cases qualifyingGovernmentFunding <;> decide

example : isRetrofitPriority true false false = true := by decide
example : isRetrofitPriority false true true = true := by decide
example : isRetrofitPriority false true false = false := by decide
example : isRetrofitPriority false false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市建筑节能条例»
