import Std

/- 《达州市市容和环境卫生管理条例》
达州市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
-/

namespace LocalLaw.«四川省».«达州市».«达州市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 管理原则。统一领导、分级负责、属地管理、公众参与、社会监督共同构成管理原则 -/
def sanitationPrinciples (leadership gradedResponsibility territorialManagement participation oversight : Bool) : Bool :=
  leadership && gradedResponsibility && territorialManagement && (participation && oversight)
theorem publicParticipationAndOversightRequired (leadership graded territorial participation oversight : Bool)
    (h : sanitationPrinciples leadership graded territorial participation oversight = true) :
    participation = true ∧ oversight = true := by
  cases leadership <;> cases graded <;> cases territorial <;>
    cases participation <;> cases oversight <;> simp_all [sanitationPrinciples]
example : sanitationPrinciples true true true true true = true := by decide
example : sanitationPrinciples true true true false true = false := by decide

/- 原文
第二十二条　临街和广场周边的商场、商店、餐馆等经营场所的经营者，不得超出门窗、外墙摆卖物品或者进行其他经营活动，不得向街面或者广场倾倒排放污水。
-/

/- 沿街及广场周边经营。受管辖经营者不得出界经营，也不得向街面或广场倾倒排放污水 -/
def storefrontBreach (coveredOperator outsideBoundary wasteWaterToStreetOrSquare : Bool) : Bool :=
  coveredOperator && (outsideBoundary || wasteWaterToStreetOrSquare)
theorem streetWastewaterIndependentlyProhibited (outsideBoundary : Bool) :
    storefrontBreach true outsideBoundary true = true := by
  cases outsideBoundary <;> decide
example : storefrontBreach true false true = true := by decide
example : storefrontBreach true false false = false := by decide

/- 原文
第四十条　推进环境空气质量、声环境质量信息化平台建设，在城市建成区人口密集的重点区域加强环境空气质量、声环境质量监测，公布监测数据。
-/

/- 环境质量监测及公开。模型覆盖建成区人口密集重点区域的空气和声环境监测及结果公开 -/
def priorityAreaMonitoringMet (priorityArea airMonitored soundMonitored published : Bool) : Bool :=
  !priorityArea || (airMonitored && soundMonitored && published)
theorem publicationRequiredInPriorityArea (airMonitored soundMonitored : Bool) :
    priorityAreaMonitoringMet true airMonitored soundMonitored false = false := by
  cases airMonitored <;> cases soundMonitored <;> decide
example : priorityAreaMonitoringMet true true true true = true := by decide
example : priorityAreaMonitoringMet true true true false = false := by decide

end LocalLaw.«四川省».«达州市».«达州市市容和环境卫生管理条例»
