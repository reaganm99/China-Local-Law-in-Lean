import Std

/- 《沈阳市故宫、福陵和昭陵保护条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128022a9f43bd
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市故宫、福陵和昭陵保护条例»

/- 原文
第十一条　福陵的重点保护区：红墙以内。福陵的一般保护区：红墙外，东、西、北各120米以内，南138米以内。福陵的建设控制地带：保护范围外北至公园围墙，东至公园围墙及该围墙至浑河北岸边线的延长线，西至三环高速公路，南至浑河北岸边线。在建设控制地带内，公园围墙内建设控制高度为6米以下；公园围墙外建筑物、构筑物的高度和建筑风格应与福陵风貌相协调。
-/

/- 限福陵一般保护区的红墙外方向距离门槛。东、西、北各至120米，南至138米，含边界。外部测绘输入先确定方向及红墙外位置，距离在模型中以整数厘米输入 -/
inductive FulingDirection
  | east | west | north | south

def Article11 (outsideRedWall : Bool) (direction : FulingDirection) (distanceCm : Nat) : Bool :=
  outsideRedWall && (match direction with
    | .east | .west | .north => decide (distanceCm ≤ 12000)
    | .south => decide (distanceCm ≤ 13800))

theorem article11_south_and_north_121m_differ :
    Article11 true .south 12100 = true ∧ Article11 true .north 12100 = false := by
  decide

example : Article11 true .south 13800 = true := by unfold Article11; decide
example : Article11 true .south 13801 = false := by unfold Article11; decide

/- 原文
第十四条　"一宫两陵"的文物维修工程必须依法上报批准，并由取得文物保护工程资质证书的单位承担。未经批准，任何单位和个人不得对"一宫两陵"进行修缮、复原等文物维修。对"一宫两陵"进行修缮、保养等文物维修必须遵守不改变文物原状的原则。
-/

/- 限一宫两陵文物维修工程的批准、资质和维修原则。将依法上报批准、承接单位取得文物保护工程资质证书及保持文物原状分别作为外部事实 -/
def Article14Repair (approved qualified retainsOriginalState : Prop) : Prop :=
  approved ∧ qualified ∧ retainsOriginalState

theorem article14_repair_requires_qualified_contractor
    {approved qualified retainsOriginalState : Prop}
    (complies : Article14Repair approved qualified retainsOriginalState) : qualified :=
  complies.2.1

example : Article14Repair True True True := by unfold Article14Repair; decide
example : ¬ Article14Repair True False True := by unfold Article14Repair; decide

/- 原文
第十六条　在"一宫两陵"建设控制地带内进行建设工程，不得破坏"一宫两陵"的历史风貌；工程设计方案须经国务院文物行政部门同意后，依法报有关部门批准。
-/

/- 限一宫两陵建设控制地带内工程对历史风貌的影响和方案审批。要求不破坏历史风貌，并由国务院文物行政部门先同意设计方案、其后依法报有关部门批准。区域、主体及依法报批事实由外部认定，时间用同一时间轴序号表示 -/
def Article16Construction (preservesHistoricalCharacter nationalConsent lawfulApproval : Prop)
    (consentTime approvalTime : Nat) : Prop :=
  preservesHistoricalCharacter ∧ nationalConsent ∧ lawfulApproval ∧ consentTime < approvalTime

theorem article16_requires_prior_design_consent
    {preservesHistoricalCharacter nationalConsent lawfulApproval : Prop}
    {consentTime approvalTime : Nat}
    (complies : Article16Construction preservesHistoricalCharacter nationalConsent lawfulApproval
      consentTime approvalTime) : consentTime < approvalTime :=
  complies.2.2.2

example : Article16Construction True True True 3 4 := by unfold Article16Construction; decide
example : ¬ Article16Construction True True True 3 3 := by unfold Article16Construction; decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市故宫、福陵和昭陵保护条例»
