import Std

/- 《鹤壁市卫河保护条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市卫河保护条例»

/- 原文
第二十六条　市、卫河流域县级人民政府应当制定本行政区域的突发生态环境事件应急预案并按照规定备案。
存在水污染事故风险隐患的单位，应当制定水污染事故应急方案，并定期组织演练。
生产、经营、储存、运输危险化学品的单位，应当采取必要措施，防止在处理安全生产事故过程中产生的废水、废液直接排入卫河干流及其淇河、共产主义渠等支流。
-/

/- 突发生态环境事件应急预案及水污染事故应急方案。市及流域县级政府须制定并按规定备案本行政区域预案，存在水污染事故风险隐患的单位须制定方案并定期演练。 -/
def governmentPlanCompliant (cityOrBasinCounty localPlan dulyFiled : Bool) : Bool :=
  !cityOrBasinCounty || (localPlan && dulyFiled)

def unitPlanCompliant (waterAccidentRisk plan regularDrills : Bool) : Bool :=
  !waterAccidentRisk || (plan && regularDrills)

theorem riskRequiresDrills (plan : Bool) :
    unitPlanCompliant true plan false = false := by
  cases plan <;> decide

example : unitPlanCompliant true true true = true := by decide
example : governmentPlanCompliant true true false = false := by decide

/- 原文
第三十二条　在河道管理范围内，不得新规划城镇建设用地、设立新的村庄或者居住点，已经规划或者设立的，不得扩大范围，并逐步搬迁退出；不得新划定永久基本农田、林地，已经划定为永久基本农田或者林地、影响防洪安全的，应当逐步退出；不得新建生产堤和漫水桥，已建生产堤和漫水桥影响防洪安全的应当及时拆除，其他生产堤和漫水桥应当逐步拆除。
-/

/- 河道管理范围内的规划及退出。禁止新增城镇建设用地规划及村庄居住点，原有者不得扩大并须逐步搬迁退出。已划定永久基本农田或林地影响防洪安全时须逐步退出。 -/
def settlementCompliant (inRiverArea newPlanningOrSettlement existing expands gradualExit : Bool) : Bool :=
  !inRiverArea || (!newPlanningOrSettlement && (!existing || (!expands && gradualExit)))

def farmlandOrForestExitRequired (inRiverArea existingDesignation impairsFloodSafety : Bool) : Bool :=
  inRiverArea && existingDesignation && impairsFloodSafety

theorem existingSettlementCannotExpand (gradualExit : Bool) :
    settlementCompliant true false true true gradualExit = false := by
  cases gradualExit <;> decide

example : settlementCompliant true false true false true = true := by decide
example : settlementCompliant true true false false false = false := by decide
example : farmlandOrForestExitRequired true true true = true := by decide
example : farmlandOrForestExitRequired true true false = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市卫河保护条例»


/- 《鹤壁市卫河保护条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市卫河保护条例».Extra39

/- 原文
第三十九条　市人民政府与安阳市、新乡市、焦作市、濮阳市人民政府在省人民政府领导下，会同海河水利委员会及其所属管理机构共同建立卫河流域汛情险情通报机制，加强汛期监测预报预警、跨区域预报预警信息共享，实现上下游之间、海河水利委员会及其所属管理机构与地方人民政府之间及时互相通报汛情险情信息。
-/

/- 卫河流域跨区域汛情险情通报机制。在省人民政府领导下，鹤壁市和列举的四市人民政府会同海河水利委员会及其所属管理机构共同建立机制，加强汛期监测预报预警和跨区域共享，实现规定各方间及时互相通报。 -/
structure WeiRiverParticipants where
  provincialLeadership : Bool
  hebi : Bool
  anyang : Bool
  xinxiang : Bool
  jiaozuo : Bool
  puyang : Bool
  haiRiverCommission : Bool
  affiliatedAuthorities : Bool

structure WeiRiverReporting where
  jointMechanism : Bool
  floodSeasonMonitoring : Bool
  floodSeasonForecasting : Bool
  floodSeasonEarlyWarning : Bool
  regionalForecastSharing : Bool
  regionalEarlyWarningSharing : Bool
  timelyReciprocalUpstreamDownstreamReporting : Bool
  timelyReciprocalCommissionAndAgenciesLocalReporting : Bool

def weiRiverReporting (p : WeiRiverParticipants) (r : WeiRiverReporting) : Bool :=
  p.provincialLeadership && p.hebi && p.anyang && p.xinxiang && p.jiaozuo && p.puyang &&
    p.haiRiverCommission && p.affiliatedAuthorities && r.jointMechanism &&
    r.floodSeasonMonitoring && r.floodSeasonForecasting && r.floodSeasonEarlyWarning &&
    r.regionalForecastSharing && r.regionalEarlyWarningSharing &&
    r.timelyReciprocalUpstreamDownstreamReporting &&
    r.timelyReciprocalCommissionAndAgenciesLocalReporting

theorem reporting_requires_anyang_participation (p : WeiRiverParticipants)
    (r : WeiRiverReporting) :
    weiRiverReporting { p with anyang := false } r = false := by
  simp [weiRiverReporting]

example : weiRiverReporting ⟨true, true, true, true, true, true, true, true⟩
    ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : weiRiverReporting ⟨true, true, false, true, true, true, true, true⟩
    ⟨true, true, true, true, true, true, true, true⟩ = false := rfl

end LocalLaw.«河南省».«鹤壁市».«鹤壁市卫河保护条例».Extra39
