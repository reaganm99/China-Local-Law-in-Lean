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
