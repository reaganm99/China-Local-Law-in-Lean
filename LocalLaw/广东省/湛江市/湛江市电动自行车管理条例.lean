import Std

/- 《湛江市电动自行车管理条例》
湛江市人民代表大会常务委员会 · 索引公布日 2020-05-12，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市电动自行车管理条例»

/- 原文
第十五条　本条例施行前购买的不符合国家标准的电动自行车，设置三年过渡期管理，由公安机关交通管理部门按照有关规定发放临时号牌，过渡期满后不得上道路行驶。
三年过渡期从本条例施行之日起计算。
-/

/- 临时号牌适用。施行前购置的不达标车辆仅在三年过渡期内适用临时号牌。 -/
def temporaryPlate (boughtBeforeCommencement belowStandard withinThreeYears : Bool) : Bool :=
  boughtBeforeCommencement && belowStandard && withinThreeYears

theorem temporaryPlate_requires_withinThreeYears (boughtBeforeCommencement belowStandard withinThreeYears : Bool)
    (h : temporaryPlate boughtBeforeCommencement belowStandard withinThreeYears = true) : withinThreeYears = true := by
  cases withinThreeYears <;> simp_all [temporaryPlate]

example : temporaryPlate true true true = true := by decide
example : temporaryPlate true true false = false := by decide

/- 原文
第二十三条　公安机关交通管理部门应当对电动自行车驾驶人的道路交通安全违法行为、处罚的执行和发生交通事故的情况等信息予以记录，对违反有关道路通行规定的驾驶人进行安全教育，督促其自觉遵法守规、文明出行。
-/

/- 交通管理职责。交通管理部门记录违法、处罚执行和事故，并对违反通行规定的驾驶人开展教育督促。 -/
def driverOversight (violationsRecorded enforcementRecorded crashesRecorded violatorsEducated violatorsUrged : Bool) : Bool :=
  violationsRecorded && enforcementRecorded && crashesRecorded && violatorsEducated && violatorsUrged

theorem driverOversight_requires_violatorsUrged (violationsRecorded enforcementRecorded crashesRecorded violatorsEducated violatorsUrged : Bool)
    (h : driverOversight violationsRecorded enforcementRecorded crashesRecorded violatorsEducated violatorsUrged = true) : violatorsUrged = true := by
  cases violatorsUrged <;> simp_all [driverOversight]

example : driverOversight true true true true true = true := by decide
example : driverOversight true true false true true = false := by decide

/- 原文
第二十六条　机关、企业事业单位、社会团体应当做好本单位内电动自行车消防安全管理工作，根据实际情况设置电动自行车停放和充电的安全及禁止标志标识，及时制止在楼梯间、楼道、疏散通道、安全出口等区域停放电动自行车及充电行为。
-/

/- 单位停放充电管理。有关单位依实际情况设置标志并及时制止在所列区域停放或充电。 -/
def parkingOversight (internalSafetyManaged suitableSigns prohibitedConductStopped : Bool) : Bool :=
  internalSafetyManaged && suitableSigns && prohibitedConductStopped

theorem parkingOversight_requires_prohibitedConductStopped (internalSafetyManaged suitableSigns prohibitedConductStopped : Bool)
    (h : parkingOversight internalSafetyManaged suitableSigns prohibitedConductStopped = true) : prohibitedConductStopped = true := by
  cases prohibitedConductStopped <;> simp_all [parkingOversight]

example : parkingOversight true true true = true := by decide
example : parkingOversight true true false = false := by decide

/- 原文
第二十八条　拟建、在建的居民区（楼）建设项目，应当同步规划建设电动自行车库（棚），并配备充电设施。
电动自行车库（棚）应当远离楼梯口，使用不燃材料搭建，具有定时充电、自动断电等功能的充电设施，并配备消防设施器材。
-/

/- 项目同步配置。拟建、在建住宅项目须同步规划建设车库棚并配备充电设施。 -/
def residentialProject (synchronizedPlanning synchronizedConstruction chargingProvided : Bool) : Bool :=
  synchronizedPlanning && synchronizedConstruction && chargingProvided

theorem residentialProject_requires_chargingProvided (synchronizedPlanning synchronizedConstruction chargingProvided : Bool)
    (h : residentialProject synchronizedPlanning synchronizedConstruction chargingProvided = true) : chargingProvided = true := by
  cases chargingProvided <;> simp_all [residentialProject]

example : residentialProject true true true = true := by decide
example : residentialProject true true false = false := by decide

/- 原文
第三十一条　电动自行车、电动自行车蓄电池销售者应当与持有危险废物经营资质的单位签订废铅蓄电池回收处置协议。
电动自行车、电动自行车蓄电池销售者应当在其销售处设立回收设施，回收所销售产品的废铅蓄电池，做好台账登记，并按照回收处置协议将回收的废铅蓄电池交由有危险废物经营资质的单位依法处置。
-/

/- 销售处回收及交付。销售者须签订资质单位协议、设点回收并登记，依协议交由有资质单位处理。 -/
def sellerRecycling (qualifiedAgreement dropOffAtSale returnedOwnProducts ledger lawfulHandover : Bool) : Bool :=
  qualifiedAgreement && dropOffAtSale && returnedOwnProducts && ledger && lawfulHandover

theorem sellerRecycling_requires_lawfulHandover (qualifiedAgreement dropOffAtSale returnedOwnProducts ledger lawfulHandover : Bool)
    (h : sellerRecycling qualifiedAgreement dropOffAtSale returnedOwnProducts ledger lawfulHandover = true) : lawfulHandover = true := by
  cases lawfulHandover <;> simp_all [sellerRecycling]

example : sellerRecycling true true true true true = true := by decide
example : sellerRecycling true false true true true = false := by decide

/- 原文
第三十四条　违反本条例第十五条第一款规定，过渡期满后驾驶不符合国家标准的电动自行车上道路行驶的，由公安机关交通管理部门处一千元罚款。
-/

/- 千元罚款触发条件。过渡期满且不达标车辆上道路行驶时，触发公安交管部门一千元罚款。 -/
def roadFineApplies (expired belowStandard drivenOnRoad : Bool) : Bool :=
  expired && belowStandard && drivenOnRoad

theorem roadFineApplies_requires_drivenOnRoad (expired belowStandard drivenOnRoad : Bool)
    (h : roadFineApplies expired belowStandard drivenOnRoad = true) : drivenOnRoad = true := by
  cases drivenOnRoad <;> simp_all [roadFineApplies]

example : roadFineApplies true true true = true := by decide
example : roadFineApplies true true false = false := by decide

/- 原文
第三十五条　违反本条例第二十条规定，从事经营性拼装、加装、改装电动自行车或者销售拼装、加装、改装电动自行车的，由市场监管部门处销售产品（包括已售出和未售出的产品）货值金额等值以上三倍以下罚款;有违法所得的，并处没收违法所得;情节严重的，依法吊销营业执照;构成犯罪的，依法追究刑事责任。
-/

/- 市场监管处罚。违法经营性拼装等或销售改装车辆触发货值罚款，有违法所得才并处没收。 -/
def forfeiture (commercialModification modifiedSale proceeds : Bool) : Bool :=
  (commercialModification || modifiedSale) && proceeds

theorem forfeiture_requires_proceeds (commercialModification modifiedSale proceeds : Bool)
    (h : forfeiture commercialModification modifiedSale proceeds = true) : proceeds = true := by
  cases proceeds <;> simp_all [forfeiture]

example : forfeiture false true true = true := by decide
example : forfeiture true false false = false := by decide

/- 原文
第三十八条　违反本条例第二十二条规定，电动自行车没有停放在划定的停车泊位内，或者车辆停放影响道路通行和市容环境的，由公安机关交通管理部门、城市管理和综合执法部门责令改正；拒不改正的，处五十元罚款。
-/

/- 拒不改正后罚款。停车不入泊位，或停放影响道路通行和市容环境，经责令拒不改正时罚五十元。 -/
def parkingFine (outsideBay affectsTrafficAndAppearance refusal : Bool) : Bool :=
  (outsideBay || affectsTrafficAndAppearance) && refusal

theorem parkingFine_requires_refusal (outsideBay affectsTrafficAndAppearance refusal : Bool)
    (h : parkingFine outsideBay affectsTrafficAndAppearance refusal = true) : refusal = true := by
  cases refusal <;> simp_all [parkingFine]

example : parkingFine false true true = true := by decide
example : parkingFine true false false = false := by decide

/- 原文
第四十一条　违反本条例第三十条、第三十一条、第三十二条关于废铅蓄电池等危险废物回收规定的，由生态环境部门依照《中华人民共和国固体废物污染环境防治法》等法律法规规定处罚。
-/

/- 危险废物回收违法处罚。违反三十至三十二条任一所涉回收规定时，由生态环境部门依法处罚。 -/
def environmentalPenalty (breach30 breach31 breach32 : Bool) : Bool :=
  breach30 || breach31 || breach32

theorem environmentalPenalty_requires_violation (breach30 breach31 breach32 : Bool)
    (h : environmentalPenalty breach30 breach31 breach32 = true) : (breach30 || breach31) = true ∨ breach32 = true := by
  unfold environmentalPenalty at h
  cases breach32 <;> simp_all

example : environmentalPenalty false true false = true := by decide
example : environmentalPenalty false false false = false := by decide

/- 原文
第四十三条　本条例所称国家标准是指《电动自行车安全技术规范》（GB17761-2018），主要指标包括具有脚踏骑行能力，具有电助动或者电驱动功能，最高设计车速不超过25km/h，整车质量小于或者等于55kg，蓄电池标称电压小于或者等于48V，电动机额定连续输出功率小于或者等于400W等要求。
国家标准如有修改，执行修改后的标准。
-/

/- 所指标准的版本。标准更新后执行更新版，旧版的所列主要指标适用于尚未更新的情形。 -/
def oldStandard (pedals powered speedCompliant massCompliant voltageCompliant outputCompliant revised : Bool) : Bool :=
  pedals && powered && speedCompliant && massCompliant && voltageCompliant && outputCompliant && !revised

theorem oldStandard_requires_no_update (pedals powered speedCompliant massCompliant voltageCompliant outputCompliant revised : Bool)
    (h : oldStandard pedals powered speedCompliant massCompliant voltageCompliant outputCompliant revised = true) : revised = false := by
  cases revised <;> simp_all [oldStandard]

example : oldStandard true true true true true true false = true := by decide
example : oldStandard true true true true true true true = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市电动自行车管理条例»
