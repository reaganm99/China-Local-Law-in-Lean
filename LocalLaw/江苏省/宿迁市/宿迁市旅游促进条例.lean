import Std

/- 《宿迁市旅游促进条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2019-04-02，施行日 2019-06-30
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市旅游促进条例»

/- 原文
第二十九条　国家机关、事业单位、国有企业的公务活动和工会组织的职工疗养休养活动，可以通过政府购买服务等方式委托符合条件的旅行社、乡村旅游经营者按照有关规定提供交通、食宿、会务等服务。
-/

/- 活动服务委托。规定范围内的活动，可以依法委托符合条件的旅行社或者乡村旅游经营者提供服务。 -/
inductive CommissionActivity where
  | publicDutiesOfSpecifiedEntity | unionRecuperation | other

inductive CommissionProvider where
  | travelAgency | ruralTourismOperator | other

def canCommission (activity : CommissionActivity) (provider : CommissionProvider)
    (qualified followsRules : Bool) : Bool :=
  let coveredActivity := match activity with
    | .publicDutiesOfSpecifiedEntity | .unionRecuperation => true
    | .other => false
  let coveredProvider := match provider with
    | .travelAgency | .ruralTourismOperator => true
    | .other => false
  coveredActivity && coveredProvider && qualified && followsRules

theorem commissionRequiresEligibility (activity : CommissionActivity)
    (provider : CommissionProvider) (followsRules : Bool) :
    canCommission activity provider false followsRules = false := by
  cases activity <;> cases provider <;> simp [canCommission]

example : canCommission .unionRecuperation .ruralTourismOperator true true = true := rfl
example : canCommission .other .travelAgency true true = false := rfl

/- 原文
第四十一条　旅行社应当使用具有车辆（船舶）营运许可证的车辆（船舶）为旅游者提供旅游客运服务。
承担旅游运输的车辆、船舶，应当配备具有相应资质的驾驶员、船员和相应的安全设施设备。
-/

/- 旅游客运。旅行社旅游客运用车船须有营运许可证，承担旅游运输的车船须配备有相应资质的人员和相应安全设施设备。 -/
def agencyTransportMeetsArticle41 (operatingPermit qualifiedCrew safetyEquipment : Bool) :
    Bool :=
  operatingPermit && qualifiedCrew && safetyEquipment

theorem agencyTransportRequiresPermitAndCrew
    (operatingPermit qualifiedCrew safetyEquipment : Bool)
    (h : agencyTransportMeetsArticle41 operatingPermit qualifiedCrew safetyEquipment = true) :
    operatingPermit = true ∧ qualifiedCrew = true := by
  cases operatingPermit <;> cases qualifiedCrew <;> simp_all [agencyTransportMeetsArticle41]

example : agencyTransportMeetsArticle41 true true true = true := rfl
example : agencyTransportMeetsArticle41 true true false = false := rfl

end LocalLaw.«江苏省».«宿迁市».«宿迁市旅游促进条例»
