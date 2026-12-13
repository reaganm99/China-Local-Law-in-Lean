import Std

/- 《太原市海绵城市建设管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2019-12-04，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
-/

namespace LocalLaw.«山西省».«太原市».«太原市海绵城市建设管理条例»

/- 原文
第十二条　下列建设工程项目的海绵城市设计方案应当
进行专家论证并出具书面意见：
（一）国家、省、市级重点建设工程项目；
（二）在湿陷性黄土、煤矿采空区等地质结构复杂区域的建设工程项目；
（三）对排水流域影响重大的河、湖、渠、公园、绿地或者占用、覆盖河、湖、渠、湿地的建设工程项目；
（四）对原有自然生态、地形地貌影响较大的建设工程项目；
（五）在重要地块占地面积超过3公顷的建设工程项目。
-/

/- 海绵城市设计方案的专家论证。五类工程任一触发专家论证及书面意见要求，重要地块的面积项以平方米计 -/
def needsExpertReview (keyProject complexGeology drainageOrWaterImpact
    ecologicalOrTerrainImpact importantParcel : Bool) (areaSqM : Nat) : Bool :=
  keyProject || complexGeology || drainageOrWaterImpact || ecologicalOrTerrainImpact ||
    (importantParcel && decide (30000 < areaSqM))

theorem importantParcelOverThreeHectares (areaSqM : Nat) (h : 30000 < areaSqM) :
    needsExpertReview false false false false true areaSqM = true := by
  simp [needsExpertReview, h]

example : needsExpertReview false false false false true 30000 = false := by decide
example : needsExpertReview false false false false true 30001 = true := by decide
example : needsExpertReview false true false false false 100 = true := by decide

/- 原文
第二十条　市政设施、公园绿地、道路广场等基础设施项目的海绵城市设施应当由各项目管理单位或者各相关行业管理部门维护管理；公共建筑、住宅小区等开发项目的海绵城市设施由产权人或者其委托的物业服务单位维护管理。
-/

/- 海绵城市设施维护管理主体。分别核对基础设施项目与开发项目的维护主体，受委托的物业服务单位须有产权人委托 -/
inductive ProjectKind where
  | infrastructure
  | development

inductive Maintainer where
  | projectManager
  | relevantIndustryDepartment
  | owner
  | propertyService (entrustedByOwner : Bool)

def eligibleMaintainer : ProjectKind → Maintainer → Bool
  | .infrastructure, .projectManager => true
  | .infrastructure, .relevantIndustryDepartment => true
  | .development, .owner => true
  | .development, .propertyService entrustedByOwner => entrustedByOwner
  | _, _ => false

theorem entrustedPropertyServiceForDevelopment (entrustedByOwner : Bool) :
    eligibleMaintainer .development (.propertyService entrustedByOwner) = true ↔
      entrustedByOwner = true := by
  rfl

example : eligibleMaintainer .infrastructure .relevantIndustryDepartment = true := rfl
example : eligibleMaintainer .development (.propertyService false) = false := rfl
example : eligibleMaintainer .development .projectManager = false := rfl

end LocalLaw.«山西省».«太原市».«太原市海绵城市建设管理条例»
