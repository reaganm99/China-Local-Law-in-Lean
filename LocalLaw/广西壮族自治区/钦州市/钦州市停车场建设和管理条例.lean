import Std

/- 《钦州市停车场建设和管理条例》
钦州市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市停车场建设和管理条例»

/- 原文
第二条　本市国土空间总体规划确定的中心城区城镇开发边界及县城城镇开发边界范围内停车场的规划、建设、使用和管理适用本条例。
公共汽车、道路旅客运输车辆、道路货物（包括危险货物）运输车辆等专用的停车场的规划、建设、使用和管理等活动不适用本条例的规定。
-/

/- 适用范围。开发边界内的停车场纳入适用范围，列举的专用停车场除外。 -/
def dedicatedLotOutsideScopeRule (central county dedicated : Bool) : Bool :=
  (central || county) && !dedicated

theorem dedicatedLotOutsideScope : dedicatedLotOutsideScopeRule true false true = false := by
  decide

example : dedicatedLotOutsideScopeRule false true false = true := by decide
example : dedicatedLotOutsideScopeRule true false true = false := by decide

/- 原文
第十四条　市、县（区）自然资源部门应当会同住房城乡建设、城市管理、公安机关交通管理等部门制定建设项目停车泊位配建标准，报同级人民政府批准后公布实施。
建设项目停车泊位配建标准至少每五年评估一次，确需变更的，应当按照评估结果进行调整。
-/

/- 评估和调整。评估间隔不得超过五年，确需变更时应依评估结果调整。 -/
def lateStandardReviewFailsRule (years : Nat) (changeNeeded adjustedByReview : Bool) : Bool :=
  decide (years ≤ 5) && (!changeNeeded || adjustedByReview)

theorem lateStandardReviewFails : lateStandardReviewFailsRule 6 false false = false := by
  decide

example : lateStandardReviewFailsRule 5 true true = true := by decide
example : lateStandardReviewFailsRule 6 false false = false := by decide

/- 原文
第十六条　既有居住区停车场或者停车泊位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用居住区共有场地设置、扩建停车场或者施划停车泊位。
按照前款规定设置、扩建停车场或者施划停车泊位的，不得违反规划、消防、绿化、环保等法律法规强制性规定。
-/

/- 共有场地设置泊位。停车位不足时，依法共同决定并满足强制规定才可利用共有场地。 -/
def sharedLotRequiresOwnerDecisionRule (shortage ownersAgreed compliant : Bool) : Bool :=
  shortage && ownersAgreed && compliant

theorem sharedLotRequiresOwnerDecision : sharedLotRequiresOwnerDecisionRule true false true = false := by
  decide

example : sharedLotRequiresOwnerDecisionRule true true true = true := by decide
example : sharedLotRequiresOwnerDecisionRule true false true = false := by decide

/- 原文
第二十条　公共停车场、经营性专用停车场的经营者应当遵守下列规定：
（一）在出入口显著位置设置停车场标志和信息公示牌。信息公示牌应当载明停车场名称、营业执照、服务内容、开放时间、空位信息、收费依据、收费标准、计费方式和监督投诉电话等内容；
（二）维护停车场内车辆停放秩序和行驶秩序；
（三）记录机动车出入信息，并妥善保管机动车出入、视频监控等记录；
（四）维护和管理停车场设施、设备，出现损坏的，应当及时修复，保持正常运行；
（五）建立健全安全管理制度，在停车场内发生火情、交通事故以及治安、刑事案件等紧急情况时，采取应急措施并及时向消防救援机构、公安机关等有关部门报告；
（六）按照智能化管理规定，向停车信息管理和服务系统上传停车泊位实时变化等相关信息；
（七）实行电子收费的停车场，应当同时提供现金收费服务；
（八）停车收费的，按照规定开具税务部门统一监制的税务发票；
（九）法律、法规规定的其他事项。
-/

/- 收费服务。实行电子收费须同时接受现金，停车收费须按规定开具税务发票。 -/
def electronicPaymentRequiresCashRule (electronic cash charges invoice : Bool) : Bool :=
  (!electronic || cash) && (!charges || invoice)

theorem electronicPaymentRequiresCash : electronicPaymentRequiresCashRule true false true true = false := by
  decide

example : electronicPaymentRequiresCashRule true true true true = true := by decide
example : electronicPaymentRequiresCashRule true false true true = false := by decide

/- 原文
第二十五条　下列区域不得设置道路停车泊位：
（一）消防车通道、消防车登高操作场地、安全出口、疏散通道、无障碍坡道、盲道以及检查井上方区域；
（二）距离能够提供充足停车位的公共停车场出入口三百米以内的，不得设置机动车停车泊位；
（三）学校、幼儿园出入口以及距上述地点三十米以内的，不得设置机动车停车泊位；
（四）不能保证预留二米以上通道的人行道；
（五）法律、法规规定不得停车或者设置停车泊位的区域、路段。
-/

/- 距离和通道宽度。机动车泊位受充足公共停车场和学校、幼儿园出入口的距离限制，人行道须至少留二米通道。 -/
def schoolDistanceIncludesThirtyRule (motor ampleLot sidewalk : Bool) (lotDistance schoolDistance clearCm : Nat) : Bool :=
  (!motor || ((!ampleLot || decide (300 < lotDistance)) && decide (30 < schoolDistance))) && (!sidewalk || decide (200 ≤ clearCm))

theorem schoolDistanceIncludesThirty : schoolDistanceIncludesThirtyRule true true true 301 30 200 = false := by
  decide

example : schoolDistanceIncludesThirtyRule true true true 301 31 200 = true := by decide
example : schoolDistanceIncludesThirtyRule true true true 301 30 200 = false := by decide

/- 原文
第三十二条　公安机关交通管理部门可以根据法律、法规规定和道路交通状况，在客运站点、公共交通枢纽、商业聚集区、学校、幼儿园、医疗机构、公共服务机构等人员聚集区域的道路两侧，设置临停快走区域，用于机动车临时停靠上下乘客。
-/

/- 临停快走区域。交管部门在符合相关法律法规及道路条件时可在人员聚集区域道路两侧设置临时上下客区域。 -/
def passengerStopRequiresRoadConditionsRule (trafficAuthority legal roadSuitable gathering roadside passengerPurpose : Bool) : Bool :=
  trafficAuthority && legal && roadSuitable && gathering && roadside && passengerPurpose

theorem passengerStopRequiresRoadConditions : passengerStopRequiresRoadConditionsRule true true false true true true = false := by
  decide

example : passengerStopRequiresRoadConditionsRule true true true true true true = true := by decide
example : passengerStopRequiresRoadConditionsRule true true false true true true = false := by decide

/- 原文
第三十五条　违反本条例规定，在公共停车场有下列情形之一的，由公安机关交通管理部门责令立即驶离；机动车驾驶人不在现场或者虽在现场但拒绝立即驶离的，处一百五十元罚款：
（一）违反本条例第二十一条第四项规定，肢体残疾人驾驶或者乘坐的机动车以外的机动车占用无障碍停车泊位，影响肢体残疾人使用的；
（二）违反本条例第二十一条第五项规定，非新能源汽车占用新能源汽车专用充能停车泊位，影响新能源汽车充能的。
-/

/- 责令驶离和罚款。公共停车场妨碍特定用途泊位使用时须责令驶离，驾驶人不在场或者拒绝驶离时处一百五十元罚款。 -/
def parkingEnforcement (publicLot accessibleViolation chargingViolation present refuses : Bool) :
    Bool × Nat :=
  let order := publicLot && (accessibleViolation || chargingViolation)
  (order, if order && (!present || refuses) then 150 else 0)

theorem presentDriverWhoLeavesHasNoFine :
    parkingEnforcement true true false true false = (true, 0) := by decide

example : parkingEnforcement true false true false false = (true, 150) := by decide
example : parkingEnforcement false true false false true = (false, 0) := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市停车场建设和管理条例»
