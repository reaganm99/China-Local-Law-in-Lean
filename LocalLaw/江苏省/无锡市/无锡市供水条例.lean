import Std

/- 《无锡市供水条例》
无锡市人民代表大会常务委员会 · 索引公布日 2021-10-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市供水条例»

/- 原文
第十六条　新建居民住宅的二次供水设施，建设单位应当委托供水企业等具有相应资质的单位组织实施建设。
新建居民住宅的二次供水设施，经验收合格后，建设单位应当与供水企业签订委托管理协议，并按照市、县级市城市供水经营服务性收费标准有关规定向供水企业支付费用。
-/

/- 新建居民住宅二次供水设施。建设阶段应委托具备资质的单位；验收合格后应与供水企业签订委托管理协议，并按规定支付费用。 -/
def secondaryWaterRequirements
    (qualifiedCommission accepted managementAgreement feesPaidAsRequired : Bool) : Bool :=
  qualifiedCommission && (!accepted || (managementAgreement && feesPaidAsRequired))

theorem acceptedSecondaryWaterRequirements (qualifiedCommission managementAgreement feesPaidAsRequired : Bool) :
    secondaryWaterRequirements qualifiedCommission true managementAgreement feesPaidAsRequired = true ↔
      qualifiedCommission = true ∧ managementAgreement = true ∧ feesPaidAsRequired = true := by
  simp [secondaryWaterRequirements, Bool.and_eq_true]

example : secondaryWaterRequirements true true true true = true := by decide
example : secondaryWaterRequirements true true true false = false := by decide

/- 原文
第四十八条　计划用水户需要调整用水计划指标，具备下列条件的，可以向供水行政主管部门提出申请：
（一）已制定节水计划；
（二）已实施节水管理及技术措施；
（三）用水量未达到水表额定流量；
（四）法律、法规规定的其他条件。
-/

/- 计划用水指标调整申请。计划用水户有调整需求，且已制定节水计划、已实施节水管理及技术措施、用水量低于水表额定流量并符合其他法定条件时，可向供水行政主管部门申请。 -/
def mayApplyToAdjustWaterPlan
    (needsAdjustment hasPlan managementImplemented technicalMeasuresImplemented otherConditions : Bool)
    (usage ratedFlow : Rat) : Bool :=
  needsAdjustment && hasPlan && managementImplemented && technicalMeasuresImplemented &&
    decide (usage < ratedFlow) && otherConditions

theorem ratedFlowBarsAdjustmentApplication (ratedFlow : Rat) :
    mayApplyToAdjustWaterPlan true true true true true ratedFlow ratedFlow = false := by
  simp [mayApplyToAdjustWaterPlan]

example : mayApplyToAdjustWaterPlan true true true true true 9 10 = true := by decide
example : mayApplyToAdjustWaterPlan true true false true true 9 10 = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市供水条例»
