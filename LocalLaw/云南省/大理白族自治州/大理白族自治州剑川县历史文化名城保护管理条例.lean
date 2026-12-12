import Std

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
大理白族自治州人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
-/

namespace LocalLaw.«云南省».«大理白族自治州».«大理白族自治州剑川县历史文化名城保护管理条例»

/- 原文
第十一条　核心保护区内，除必要的基础设施和公共服务设施以外，不得进行新建、扩建活动。
不符合保护规划，影响历史格局、街巷肌理和历史风貌的建筑物、构筑物应当逐步改造或者拆除。符合法定补偿条件的，由县人民政府依法予以补偿。
-/

/- 核心保护区新建及扩建。核心保护区内禁止新建、扩建，必要的基础设施和公共服务设施适用例外。 -/
inductive CoreConstructionKind where
  | newBuild | expansion | alteration
  deriving DecidableEq

def coreConstructionProhibited (kind : CoreConstructionKind)
    (inCore necessaryInfrastructure necessaryPublicService : Bool) : Prop :=
  inCore = true ∧ (kind = .newBuild ∨ kind = .expansion) ∧
    necessaryInfrastructure = false ∧ necessaryPublicService = false

theorem coreConstructionProhibited_iff (kind : CoreConstructionKind)
    (infrastructure publicService : Bool)
    (h : kind = .newBuild ∨ kind = .expansion) :
    coreConstructionProhibited kind true infrastructure publicService ↔
      infrastructure = false ∧ publicService = false := by
  simp [coreConstructionProhibited, h]

example : coreConstructionProhibited .expansion true false false := by
  unfold coreConstructionProhibited
  decide

example : ¬ coreConstructionProhibited .newBuild true false true := by
  unfold coreConstructionProhibited
  decide

/- 原文
第十二条　建设控制区内，新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，设计方案按规定程序进行审批，批准后方可实施。
-/

/- 建设控制区内建筑物、构筑物的新建、改建及扩建。建设活动须同时符合建设控制要求并取得设计方案批准。 -/
def meetsControlZoneConstructionRequirements
    (matchesPlan designApproved : Bool) : Prop :=
  matchesPlan = true ∧ designApproved = true

theorem approvedDesignStillNeedsPlanCompliance (matchesPlan : Bool) :
    meetsControlZoneConstructionRequirements matchesPlan true ↔
      matchesPlan = true := by
  simp [meetsControlZoneConstructionRequirements]

example : meetsControlZoneConstructionRequirements true true := by
  unfold meetsControlZoneConstructionRequirements
  decide

example : ¬ meetsControlZoneConstructionRequirements true false := by
  unfold meetsControlZoneConstructionRequirements
  decide

end LocalLaw.«云南省».«大理白族自治州».«大理白族自治州剑川县历史文化名城保护管理条例»
