import Std

/- 《昆山深化两岸产业合作试验区条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
-/

namespace LocalLaw.«江苏省».«本级».«昆山深化两岸产业合作试验区条例»

/- 原文
第六条　省人民政府支持试验区创新行政管理体制机制，推动试验区与行政区融合发展。
省人民政府、苏州市人民政府采用赋权清单形式，在试验区内赋予昆山市人民政府有关省和设区的市经济社会管理权限。对下放的权力事项同步调整监管层级，对委托的权力事项依法履行委托手续，并明确事中事后监管措施。
昆山市人民政府行使省级、设区的市经济社会管理权限的具体目录和实施机构，应当向社会公布。
-/

/- 行政赋权方式与公布要求。下放事项同步调整监管层级，委托事项依法履行手续并明确事中事后监管措施。权限目录与实施机构应向社会公布。 -/
inductive GrantMethod where
  | delegation | entrustment

def satisfiesGrantRequirements (method : GrantMethod)
    (levelAdjusted proceduresCompleted oversightSpecified
      catalogPublished agencyPublished : Bool) : Bool :=
  (match method with
    | .delegation => levelAdjusted
    | .entrustment => proceduresCompleted && oversightSpecified) &&
  catalogPublished && agencyPublished

theorem entrustmentRequiresProcedureMeasuresAndPublication
    (levelAdjusted proceduresCompleted oversightSpecified catalogPublished agencyPublished : Bool) :
    satisfiesGrantRequirements .entrustment levelAdjusted proceduresCompleted oversightSpecified
      catalogPublished agencyPublished = true ↔
    proceduresCompleted = true ∧ oversightSpecified = true ∧
      catalogPublished = true ∧ agencyPublished = true := by
  simp [satisfiesGrantRequirements, Bool.and_eq_true, and_assoc]

example : satisfiesGrantRequirements .entrustment false true true true true = true := by decide
example : satisfiesGrantRequirements .entrustment true true false true true = false := by decide

/- 原文
第十三条　支持试验区开展自然资源管理综合改革试点，在资源节约利用、城市更新改造、土地二级市场监管、生态保护修复等方面先行先试。
支持试验区推动土地复合开发利用、用途合理转换，探索增加混合产业用地供给，提升节约集约用地水平。
试验区内的企业因产业转型和科技创新，需要建设研发设计以及生产性服务设施的，在符合国土空间规划前提下，可以调整研发设计以及生产性服务设施的用地和建筑面积的控制指标。
-/

/- 研发设计及生产性服务设施指标调整。试验区内企业因产业转型和科技创新确有设施建设需要，且符合国土空间规划时，可以调整相关用地与建筑面积指标。 -/
def eligibleForAreaControlAdjustment
    (enterpriseInZone transformationAndInnovation facilityNeeded compliesWithPlan : Bool) : Bool :=
  enterpriseInZone && transformationAndInnovation && facilityNeeded && compliesWithPlan

theorem planningComplianceRequired
    (enterpriseInZone transformationAndInnovation facilityNeeded : Bool) :
    eligibleForAreaControlAdjustment enterpriseInZone transformationAndInnovation facilityNeeded
      false = false := by
  simp [eligibleForAreaControlAdjustment]

example : eligibleForAreaControlAdjustment true true true true = true := by decide
example : eligibleForAreaControlAdjustment true false true true = false := by decide

end LocalLaw.«江苏省».«本级».«昆山深化两岸产业合作试验区条例»
