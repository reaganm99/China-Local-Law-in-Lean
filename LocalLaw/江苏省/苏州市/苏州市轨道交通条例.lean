import Std

/- 《苏州市轨道交通条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市轨道交通条例»

/- 原文
第二十一条　因地质条件或者其他特殊情况，需要增加或者减少轨道交通控制保护区范围的，自然资源和规划主管部门应当会同轨道交通经营单位制订调整方案，报同级人民政府批准。
-/

/- 轨道交通控制保护区范围调整。因地质条件或其他特殊情况需要增减保护区范围时，由自然资源和规划主管部门会同经营单位制订调整方案并报同级人民政府批准。 -/
def protectionZoneAdjustmentCompliant
    (geologicalCondition otherSpecialCondition rangeChangeNeeded jointPlan sameLevelApproval : Bool) :
    Bool :=
  !((geologicalCondition || otherSpecialCondition) && rangeChangeNeeded) ||
    (jointPlan && sameLevelApproval)

theorem protectionZoneAdjustmentRequiresApproval (approved : Bool) :
    protectionZoneAdjustmentCompliant false true true true approved = approved := by
  cases approved <;> rfl

example : protectionZoneAdjustmentCompliant true false true true true = true := by decide
example : protectionZoneAdjustmentCompliant true false true true false = false := by decide

/- 原文
第四十四条　在轨道交通沿线举办大型群众性活动，可能引起轨道交通客流量激增或者影响轨道交通出入口正常通行的，公安机关应当对安全工作方案中有关交通疏导措施等内容征求交通运输主管部门、轨道交通经营单位的意见。
-/

/- 沿线大型群众性活动交通疏导措施征求意见。沿线举办大型群众性活动，可能引起客流量激增或影响出入口正常通行时，公安机关须就安全工作方案相关内容征求交通运输主管部门和轨道交通经营单位意见。 -/
def eventTrafficConsultationComplete
    (largeEventAlongLine surgePossible accessImpactPossible transportConsulted operatorConsulted : Bool) :
    Bool :=
  !(largeEventAlongLine && (surgePossible || accessImpactPossible)) ||
    (transportConsulted && operatorConsulted)

theorem eventTrafficPlanRequiresOperatorConsultation (operatorConsulted : Bool) :
    eventTrafficConsultationComplete true false true true operatorConsulted = operatorConsulted := by
  cases operatorConsulted <;> rfl

example : eventTrafficConsultationComplete true true false true true = true := by decide
example : eventTrafficConsultationComplete true true false true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市轨道交通条例»


/- 《苏州市轨道交通条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市轨道交通条例».Extra6

/- 原文
第六条　市、县级市（区）人民政府确定的轨道交通经营单位具体实施轨道交通的建设、运营及其相关的综合开发工作，并按照本条例的授权实施行政处罚。
-/

/- 单位职责和处罚权限。市、县级市区政府确定的经营单位具体实施轨道交通建设、运营及相关综合开发，行政处罚依条例授权实施。 -/
def railOperatorMandate (governmentDesignated carriesOutConstruction operates developsRelatedProjects : Bool) : Bool :=
  governmentDesignated && carriesOutConstruction && operates && developsRelatedProjects

def railOperatorPenaltyAuthority (governmentDesignated authorizedByRegulation : Bool) : Bool :=
  governmentDesignated && authorizedByRegulation

theorem railOperatorPenaltyAuthorityIff (governmentDesignated authorizedByRegulation : Bool) :
    railOperatorPenaltyAuthority governmentDesignated authorizedByRegulation = true ↔
    governmentDesignated = true ∧ authorizedByRegulation = true := by
  simp [railOperatorPenaltyAuthority, Bool.and_eq_true]

example : railOperatorPenaltyAuthority true true = true := by decide
example : railOperatorPenaltyAuthority true false = false := by decide
example : railOperatorMandate true true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市轨道交通条例».Extra6
