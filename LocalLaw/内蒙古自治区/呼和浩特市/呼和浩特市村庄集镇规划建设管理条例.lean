import Std

/- 《呼和浩特市村庄集镇规划建设管理条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612891e7304888
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市村庄集镇规划建设管理条例»

/- 原文
第十二条　村民使用集体土地新建住宅、乡镇企业、公用设施、公益事业的，必须经乡（镇）人民政府审核，旗县级人民政府建设行政主管部门审查同意，并出具《村庄、集镇规划选址意见书》后，方可向旗县级以上人民政府土地管理部门办理用地手续。
-/

/- 村民使用集体土地新建条列项目。将乡镇审核、旗县建设部门同意和取得规划选址意见书作为办理用地手续的前置条件 -/
def landProcedureReady (townReview countyApproval siteOpinion : Bool) : Bool :=
  townReview && countyApproval && siteOpinion

theorem missingSiteOpinion (townReview countyApproval : Bool) :
    landProcedureReady townReview countyApproval false = false := by
  cases townReview <;> cases countyApproval <;> decide

example : landProcedureReady true true true = true := by decide
example : landProcedureReady true false true = false := by decide

/- 原文
第二十条　国道、省道沿线的村庄、集镇，其所有建设项目必须在公路的一侧进行建设。
临近公路的各类建筑物、构筑物边缘或者设施边缘与公路边沟外缘距离，国道不少于２０米，省道不少于１５米，县道不少于１０米，乡道不少于５米。
-/

/- 临近公路的项目边缘及国道省道沿线建设布局。以厘米计边缘距边沟外缘的最小距离，国道、省道沿线村庄集镇另须在公路一侧建设 -/
inductive RoadClass where
  | national | provincial | county | township

def minimumOffsetCm : RoadClass → Nat
  | .national => 2000
  | .provincial => 1500
  | .county => 1000
  | .township => 500

def roadsideCompliance (road : RoadClass) (offsetCm : Nat)
    (villageAlongRoad onOneSide : Bool) : Bool :=
  let layoutOK := match road with
    | .national | .provincial => !villageAlongRoad || onOneSide
    | .county | .township => true
  decide (minimumOffsetCm road ≤ offsetCm) && layoutOK

theorem provincialRoadRequiresOneSide (offsetCm : Nat) :
    roadsideCompliance .provincial offsetCm true false = false := by
  simp [roadsideCompliance]

example : roadsideCompliance .national 2000 true true = true := by decide
example : roadsideCompliance .township 499 true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市村庄集镇规划建设管理条例»


/- 《呼和浩特市村庄集镇规划建设管理条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612891e7304888
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市村庄集镇规划建设管理条例».Extra16

/- 原文
第十六条　《村庄、集镇规划选址意见书》有效期为一年，期满未取得用地批准文件的，该意见书自行失效。
-/

/- 选址意见书有效期。有效期一年，期满未取得用地批准文件则自行失效，期限计算由调用方按历法提供。 -/
def planningOpinionAutomaticallyExpired (oneYearElapsed landUseApproved : Bool) : Bool :=
  oneYearElapsed && !landUseApproved
theorem planningOpinionExpiryIff (oneYearElapsed landUseApproved : Bool) :
    planningOpinionAutomaticallyExpired oneYearElapsed landUseApproved = true ↔
    oneYearElapsed = true ∧ landUseApproved = false := by
  cases oneYearElapsed <;> cases landUseApproved <;> decide
example : planningOpinionAutomaticallyExpired true false = true := by decide
example : planningOpinionAutomaticallyExpired true true = false := by decide

/- 原文
第二十一条　在村庄、集镇规划区内，凡建筑跨度、跨径６米以上，高４５米以上或者二层以上（含二层）的建筑工程，必须由取得相应设计资格证书的单位进行设计，或者选用适合当地的通用设计、标准设施。
-/

/- 资格设计的工程门槛。规划区内达到所列跨度、跨径、高度或层数门槛的，须由相应资格单位设计，或选用适合当地的通用设计、标准设施；尺寸以厘米表示。 -/
def qualifyingBuildingDesignRequired (inPlanningZone : Bool) (span height storeys : Nat) : Bool :=
  inPlanningZone && decide (600 ≤ span ∨ 450 ≤ height ∨ 2 ≤ storeys)
def qualifyingBuildingDesignComplies (needsQualifiedDesign qualifiedFirm suitableStandardDesignOrFacilities : Bool) : Bool :=
  !needsQualifiedDesign || qualifiedFirm || suitableStandardDesignOrFacilities
theorem twoStoreyDesignRequirement (span height : Nat) :
    qualifyingBuildingDesignRequired true span height 2 = true := by
  simp [qualifyingBuildingDesignRequired]
example : qualifyingBuildingDesignRequired true 599 449 1 = false := by decide
example : qualifyingBuildingDesignRequired true 600 449 1 = true := by decide
example : qualifyingBuildingDesignComplies true false false = false := by decide

/- 原文
第二十二条　在村庄、集镇规划区内，凡建筑跨度在６米、高度４５米以内或者二层以下小型民用建筑工程，可以由具有设计能力和实践经验的技术人员进行设计，但要符合建筑工程设计规范要求。
-/

/- 小型民用建筑设计人。规划区内属于本条规定的小型民用建筑工程，具备设计能力及实践经验的技术人员可以设计，但须符合规范。尺寸以厘米表示。 -/
def smallCivilBuildingDesignPermitted (planningZone smallCivilBuilding capable experienced followsCode : Bool)
    (span height storeys : Nat) : Bool :=
  planningZone && smallCivilBuilding && decide ((span ≤ 600 ∧ height ≤ 450) ∨ storeys < 2) &&
    capable && experienced && followsCode
theorem smallCivilBuildingDesignCompliance (capable experienced followsCode : Bool) :
    smallCivilBuildingDesignPermitted true true capable experienced followsCode 500 400 1 = true ↔
    capable = true ∧ experienced = true ∧ followsCode = true := by
  simp [smallCivilBuildingDesignPermitted, Bool.and_eq_true, and_assoc]
example : smallCivilBuildingDesignPermitted true true true true true 500 400 1 = true := by decide
example : smallCivilBuildingDesignPermitted true true true false true 500 400 1 = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市村庄集镇规划建设管理条例».Extra16
