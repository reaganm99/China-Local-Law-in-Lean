import Std

/- 《抚顺市城乡规划管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f43650344b
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城乡规划管理条例»

/- 原文
第三十三条　建筑设计单位应当按照城乡规划主管部门确定的规划条件进行设计，建筑面积不得超出规划条件确定的建筑总量，其中计入容积率的计算办法由市人民政府另行规定。
-/

/- 建筑设计单位规划条件和面积上限。建筑设计须符合主管部门确定的规划条件，建筑面积须不超过建筑总量 -/
def planningDesignCompliance (followsPlanningConditions : Bool) (floorArea allowedTotal : Nat) : Bool :=
  followsPlanningConditions && decide (floorArea ≤ allowedTotal)

theorem designAtAreaLimit (followsPlanningConditions : Bool) (allowedTotal : Nat) :
    planningDesignCompliance followsPlanningConditions allowedTotal allowedTotal = followsPlanningConditions := by
  simp [planningDesignCompliance]

example : planningDesignCompliance true 120 120 = true := by decide
example : planningDesignCompliance true 121 120 = false := by decide
example : planningDesignCompliance false 120 120 = false := by decide

/- 原文
第四十四条　对公众利益、公共环境和历史、自然、文化遗产可能产生重大影响，或者社会争议较大的建设项目，应当报市、县人民代表大会常务委员会审议，审议意见交同级人民政府处理。
-/

/- 建设项目报审触发条件。可能产生所列重大影响或者社会争议较大的建设项目须报市、县人大常委会审议 -/
def projectReviewRequired (possibleMajorListedImpact substantialSocialDispute : Bool) : Bool :=
  possibleMajorListedImpact || substantialSocialDispute

theorem projectReviewRequired_requirements (possibleMajorListedImpact substantialSocialDispute : Bool)
    (h : substantialSocialDispute = true) : projectReviewRequired possibleMajorListedImpact substantialSocialDispute = true := by
  simp [projectReviewRequired, h]

example : projectReviewRequired false true = true := by decide
example : projectReviewRequired false false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城乡规划管理条例»
