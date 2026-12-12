import Std

/- 《衢州市城市绿化条例》
衢州市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市城市绿化条例»

/- 原文
第五条　市、县（市、区）住房和城乡建设行政主管部门主管本城市规划区的城市绿化监督管理工作。
规划、综合行政执法、林业、交通运输、水利、国土资源、民政、财政等行政主管部门根据有关法律、法规、规章规定，履行各自职责范围内的城市绿化工作。
衢州绿色产业集聚区管委会、市西区管委会按照规定职责负责本辖区范围内城市绿化相关工作。
城市规划区内的乡（镇）人民政府、街道办事处按照规定职责负责本辖区范围内城市绿化相关工作。
-/

/- 第一款，城市绿化监督管理的主管机关。市、县（市、区）住建行政主管部门负责本城市规划区的城市绿化监督管理 -/
inductive GreeningOffice where
  | cityHousing | countyHousing | other

def leadsGreeningOversight (office : GreeningOffice) (ownPlanningArea : Bool) : Bool :=
  match office with
  | .cityHousing | .countyHousing => ownPlanningArea
  | .other => false

theorem housingDepartmentInOwnPlanningArea :
    leadsGreeningOversight .cityHousing true = true ∧
    leadsGreeningOversight .countyHousing true = true := by decide

example : leadsGreeningOversight .countyHousing true = true := by decide
example : leadsGreeningOversight .cityHousing false = false := by decide

/- 原文
第十四条　城市绿地系统规划确定的城市规划绿地和已建城市绿地，任何单位和个人不得擅自占用或者改变其使用性质。确需占用或者改变使用性质的，应当经县级以上城市绿化行政主管部门和规划行政主管部门同意后，报同级人民政府批准。经批准的，应当实行就近易地绿化；不能易地绿化的，按照规定缴纳城市绿化补偿费。
已建成且纳入绿地率指标统计的立体绿化，任何单位和个人不得擅自占用或者拆除。确需占用或者拆除的，应当经县级以上城市绿化行政主管部门批准。经批准的，应当在建设项目完成后予以恢复；无法恢复或者恢复后减少的，按照规定缴纳城市绿化补偿费。
以出让方式提供国有土地使用权的住宅、商业、办公类建设项目，不适用本条第一款和第二款规定。
违反本条第一款规定，擅自占用或者改变城市绿地系统规划确定的城市规划绿地和已建城市绿地使用性质的，由综合行政执法部门责令限期改正；造成损失的，处所占绿化用地面积的城市绿化补偿费一至三倍罚款。
违反本条第二款规定，擅自占用或者拆除已建成且纳入绿地率指标统计的立体绿化，或者拆除后未及时恢复立体绿化的，由综合行政执法部门责令限期改正；造成损失的，处受损立体绿化折算抵扣绿地面积的城市绿化补偿费一至三倍罚款。
-/

/- 第一款与第三款，适用该款的绿地变更及补偿条件。确需占用或变更规定绿地且未落入第三款例外时，须两部门同意和同级政府批准；经批准且不能易地绿化时缴纳补偿费 -/
def approvedGreenSpaceChange (coveredChange needed grantException greeningConsent
    planningConsent governmentApproval : Bool) : Bool :=
  coveredChange && needed && !grantException && greeningConsent &&
    planningConsent && governmentApproval

def greenSpaceCompensationDue (approvedChange nearbyRelocationPossible : Bool) : Bool :=
  approvedChange && !nearbyRelocationPossible

theorem compensationWhenRelocationImpossible :
    greenSpaceCompensationDue (approvedGreenSpaceChange true true false true true true) false =
      true := by decide

example : greenSpaceCompensationDue (approvedGreenSpaceChange true true false true true true) true =
    false := by decide
example : approvedGreenSpaceChange true true true true true true = false := by decide
example : approvedGreenSpaceChange true true false true false true = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市城市绿化条例»
