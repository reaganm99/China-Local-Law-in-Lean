import Std

/- 《宁夏回族自治区市容环境卫生管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区市容环境卫生管理条例»

/- 原文
第二十三条　对道路范围外停放、影响城市市容环境的废弃汽车，市容环境卫生行政主管部门依据相关法律法规，组织引导车辆所有人自行清理和依法处置。
互联网租赁自行车运营企业应当履行企业主体责任，遵守设区的市、县（市、区）人民政府及其有关部门允许的投放范围、数量和相关管理要求，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，及时回收故障、破损、废弃车辆。承租人应当文明使用互联网租赁车辆，使用后有序停放。
-/

/- 第二款。互联网租赁自行车运营企业的投放应符合主管机关允许的范围、数量及相关管理要求。 -/
def deploymentComplies (withinArea followsRequirements : Bool) (quantity limit : Nat) : Bool :=
  withinArea && decide (quantity ≤ limit) && followsRequirements

theorem excess_bicycles_fail_deployment_check
    (withinArea followsRequirements : Bool) (quantity limit : Nat) (h : limit < quantity) :
    deploymentComplies withinArea followsRequirements quantity limit = false := by
  simp [deploymentComplies, Nat.not_le.mpr h]

example : deploymentComplies true true 100 100 = true := by decide
example : deploymentComplies true true 101 100 = false := by decide
example : deploymentComplies false true 90 100 = false := by decide

/- 原文
第二十八条　一切单位和个人，都不得在城市建筑物、设施以及树木上涂写、刻画。
单位和个人在城市建筑物、设施上张挂、张贴宣传品等，应当经市容环境卫生行政主管部门或者其他有关部门批准。
-/

/- 第二款。单位或个人在城市建筑物、设施上张挂或张贴宣传品，应经市容环境卫生行政主管部门或其他有关部门批准。 -/
def violatesPostingApproval (onCityBuildingOrFacility hangsOrPosts : Bool)
    (sanitationApproval otherCompetentApproval : Bool) : Bool :=
  onCityBuildingOrFacility && hangsOrPosts && !(sanitationApproval || otherCompetentApproval)

theorem city_posting_requires_approval (sanitationApproval otherCompetentApproval : Bool) :
    violatesPostingApproval true true sanitationApproval otherCompetentApproval = true ↔
      sanitationApproval = false ∧ otherCompetentApproval = false := by
  cases sanitationApproval <;> cases otherCompetentApproval <;> decide

example : violatesPostingApproval true true false false = true := by decide
example : violatesPostingApproval true true false true = false := by decide
example : violatesPostingApproval false true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区市容环境卫生管理条例»
