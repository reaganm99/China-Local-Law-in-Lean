import Std

/- 《铁岭市电动车管理条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2020-05-18，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市电动车管理条例»

/- 原文
第七条　电动车所有人应当在规定时间内持下列材料，向公安机关交通管理部门申请办理登记：
（一）电动车所有人的身份证明；
（二）购车发票等车辆来源证明；
（三）车辆出厂合格证明；
（四）申请残疾人电动轮椅车登记的，需要提供《中华人民共和国残疾人证》和县级以上医院对其具有驾驶体能的相关证明；
（五）法律法规规定应当提交的其他证明、凭证。
-/

/- 登记申请的材料。所有人身份证明、车辆来源及出厂合格证明和依法要求的其他材料按规定提交；残疾人电动轮椅车另需残疾人证和县级以上医院出具的驾驶体能相关证明 -/
def registrationMaterialsComplete (identity origin factory otherRequired wheelchair disabilityCard fitnessEvidence : Bool) : Bool :=
  identity && origin && factory && otherRequired && (!wheelchair || (disabilityCard && fitnessEvidence))

theorem wheelchairNeedsFitnessEvidence :
    registrationMaterialsComplete true true true true true true false = false := by decide

example : registrationMaterialsComplete true true true true true true true = true := by decide
example : registrationMaterialsComplete true true true true false false false = true := by decide
example : registrationMaterialsComplete true false true true false false false = false := by decide

/- 原文
第九条　邮政、快递、环卫等专用电动车需要加装载物车箱和遮雨蓬的，应当按照规定的外形尺寸、箱体颜色等标准加装，经公安机关交通管理部门查验同意后，方可申请办理登记、备案。
-/

/- 专用电动车加装后的登记、备案申请条件。对需加装载物车箱和遮雨蓬的邮政、快递、环卫等专用电动车，加装须符合有关标准并经公安交管部门查验同意 -/
def meetsEquipmentApplicationCondition (installationMeetsStandards trafficApproval : Bool) : Bool :=
  installationMeetsStandards && trafficApproval

theorem equipmentRequiresTrafficApproval (installationMeetsStandards : Bool) :
    meetsEquipmentApplicationCondition installationMeetsStandards false = false := by
  cases installationMeetsStandards <;> decide

example : meetsEquipmentApplicationCondition true true = true := by decide
example : meetsEquipmentApplicationCondition false true = false := by decide

/- 原文
第二十七条　本条例施行之前购买（以开具发票时间为准）的电动车，所有人应当在本条例施行之日起6个月内，向居住地所在辖区公安机关交通管理部门申请登记、备案，逾期不申请登记、备案的，不得上道路行驶。
-/

/- 施行前购车的登记、备案过渡期。以发票时间确定是否属施行前购车；施行之日起六个月内须向居住地辖区公安交管部门申请，逾期未申请不得上道路行驶 -/
def barredByTransitionRule (invoicePredatesEffectiveDate pastSixMonthDeadline timelyApplicationInHomeJurisdiction : Bool) : Bool :=
  invoicePredatesEffectiveDate && pastSixMonthDeadline && !timelyApplicationInHomeJurisdiction

theorem preEffectiveVehicleAfterDeadline (timelyApplicationInHomeJurisdiction : Bool) :
    barredByTransitionRule true true timelyApplicationInHomeJurisdiction =
      !timelyApplicationInHomeJurisdiction := by
  cases timelyApplicationInHomeJurisdiction <;> decide

example : barredByTransitionRule true true false = true := by decide
example : barredByTransitionRule true false false = false := by decide
example : barredByTransitionRule false true false = false := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭市电动车管理条例»


/- 《铁岭市电动车管理条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2020-05-18，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市电动车管理条例».Extra11

/- 原文
第十一条　电动车应当在规定位置悬挂公安机关交通管理部门核发的号牌、临时号牌后，方可上道路行驶。
-/

/- 第十一条全文。电动车上道路行驶前，须在规定位置悬挂公安机关交通管理部门核发的号牌或临时号牌。 -/
inductive Plate where
  | regular
  | temporary
  | absent

def satisfiesRoadUsePlateRequirement (plate : Plate)
    (issuedByTrafficPolice displayedAtRequiredPosition : Bool) : Bool :=
  match plate with
  | .regular | .temporary => issuedByTrafficPolice && displayedAtRequiredPosition
  | .absent => false

theorem temporaryPlateHasSameConditions (issued positioned : Bool) :
    satisfiesRoadUsePlateRequirement .temporary issued positioned =
      satisfiesRoadUsePlateRequirement .regular issued positioned := rfl

example : satisfiesRoadUsePlateRequirement .temporary true true = true := by decide
example : satisfiesRoadUsePlateRequirement .regular false true = false := by decide
example : satisfiesRoadUsePlateRequirement .temporary true false = false := by decide
example : satisfiesRoadUsePlateRequirement .absent true true = false := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭市电动车管理条例».Extra11
