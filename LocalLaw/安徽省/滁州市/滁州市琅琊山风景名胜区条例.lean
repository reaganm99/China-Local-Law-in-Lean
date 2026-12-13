import Std

/- 《滁州市琅琊山风景名胜区条例》
滁州市人民代表大会常务委员会 · 索引公布日 2018-07-02，施行日 2018-07-02
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市琅琊山风景名胜区条例»

/- 原文
第二十五条　在风景名胜区内设置、张贴商业广告，举办大型或者营业性的游乐、演出、会展以及其他影响生态和景观的活动，应当经风景名胜区管理机构审核后，依法报有关主管部门批准。
-/

/- 全条。景区内特定活动须先经景区管理机构审核，再依法报主管部门批准 -/
def requiresScenicReviewAndApproval
    (inScenicArea commercialAdvertising coveredEvent largeEvent forProfit
      otherEcologicalAndLandscapeImpact : Bool) : Prop :=
  (inScenicArea && (commercialAdvertising || (coveredEvent && (largeEvent || forProfit)) ||
    otherEcologicalAndLandscapeImpact)) = true

theorem largeEventRequiresReviewAndApproval
    (commercialAdvertising forProfit otherEcologicalAndLandscapeImpact : Bool) :
    requiresScenicReviewAndApproval true commercialAdvertising true true forProfit
      otherEcologicalAndLandscapeImpact := by
  cases commercialAdvertising <;> rfl

example : requiresScenicReviewAndApproval true false true false true false := by rfl
example : ¬ requiresScenicReviewAndApproval false true true true true true := by
  unfold requiresScenicReviewAndApproval
  decide

/- 原文
第二十七条　进入风景名胜区的游客和其他人员，应当自觉遵守风景名胜区的游览、安全等有关管理规定。
禁止擅自进入未开发开放区域进行游览、探险等影响风景名胜区资源安全和人身安全的活动。
在风景名胜区内搭建帐篷等野营设施应当在风景名胜区管理机构指定的区域进行。 
-/

/- 第三款。景区内搭建帐篷等野营设施须在景区管理机构指定区域进行 -/
def violatesCampingLocationRule
    (inScenicArea setsUpCampingFacilities inDesignatedArea : Bool) : Prop :=
  (inScenicArea && setsUpCampingFacilities && !inDesignatedArea) = true

theorem campingOutsideDesignatedAreaViolatesLocationRule
    (inScenicArea setsUpCampingFacilities inDesignatedArea : Bool)
    (inside : inScenicArea = true) (installation : setsUpCampingFacilities = true)
    (outside : inDesignatedArea = false) :
    violatesCampingLocationRule inScenicArea setsUpCampingFacilities inDesignatedArea := by
  simp [violatesCampingLocationRule, inside, installation, outside]

example : violatesCampingLocationRule true true false := by rfl
example : ¬ violatesCampingLocationRule true true true := by
  unfold violatesCampingLocationRule
  decide

/- 原文
第三十条　风景名胜区管理机构应当加强风景名胜区秩序维护和安全保障管理：
（一）根据风景名胜区游客容量，规划游览线路，禁止超过允许容量接纳游客；
（二）建立健全安全保障制度，制定突发事件应急预案，定期开展应急演练，明确救助机构和救助人员职责；
（三）完善服务设施，设置规范的地名标志、路标和景点、景物说明标志，在风景名胜区险要部位设置符合要求的安全设施和警示标志；
（四）落实消防安全责任制，明确消防责任，完善消防设施。
-/

/- 第一项后段。景区管理机构禁止超过允许容量接纳游客 -/
def admissionProhibitedByCapacity
    (visitorCount additionalVisitors allowedCapacity : Nat) : Prop :=
  allowedCapacity < visitorCount + additionalVisitors

theorem admittingOneVisitorAtCapacityIsProhibited (visitorCount allowedCapacity : Nat)
    (full : visitorCount = allowedCapacity) :
    admissionProhibitedByCapacity visitorCount 1 allowedCapacity := by
  subst visitorCount
  exact Nat.lt_succ_self allowedCapacity

example : admissionProhibitedByCapacity 10 2 11 := by
  unfold admissionProhibitedByCapacity
  decide
example : ¬ admissionProhibitedByCapacity 10 1 11 := by
  unfold admissionProhibitedByCapacity
  decide

end LocalLaw.«安徽省».«滁州市».«滁州市琅琊山风景名胜区条例»
