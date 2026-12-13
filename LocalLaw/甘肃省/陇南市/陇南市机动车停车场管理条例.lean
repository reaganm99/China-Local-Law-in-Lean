import Std

/- 《陇南市机动车停车场管理条例》
陇南市人民代表大会常务委员会 · 索引公布日 2023-10-31，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市机动车停车场管理条例»

/- 原文
第三条　本条例所称机动车停车场，是指供各种机动车停放的场所，包括公共停车场、专用停车场、临时停车场、道路临时停车泊位。
公共停车场，指在城市道路范围外为社会公众提供机动车停放服务的场所。
专用停车场，指在城市道路范围外供特定对象停放机动车以及危险化学品运输等特种车辆停放的场所。
临时停车场，指临时设置停放机动车的场所。
道路临时停车泊位，指在城市道路范围内依法施划的供机动车临时停放的场所。
-/

/- 公共停车场分类。城市道路范围外面向社会公众提供机动车停放服务的场所属于公共停车场。 -/
def isPublicParkingLot (outsideUrbanRoad openToPublic offersMotorVehicleParking : Bool) : Bool :=
  outsideUrbanRoad && openToPublic && offersMotorVehicleParking

theorem isPublicParkingLotRule (outsideUrbanRoad openToPublic offersMotorVehicleParking : Bool) :
    isPublicParkingLot outsideUrbanRoad openToPublic offersMotorVehicleParking = (outsideUrbanRoad && openToPublic && offersMotorVehicleParking) := by
  rfl

example : isPublicParkingLot true true true = true := by decide
example : isPublicParkingLot false false false = false := by decide

/- 原文
第六条　鼓励单位、个人利用地上地下空间建设停车场。
鼓励投资建设机械式立体停车库等集约化的停车设施。
鼓励专用停车场向社会开放，危险化学品专用停车场除外。
鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人开展维护停车秩序等志愿活动。
市、县（区）人民政府对企业事业单位、社会力量投资建设公共停车场按规定给予优惠，具体优惠政策依据有关规定实施。
-/

/- 投资建设公共停车场优惠。市、县（区）人民政府对企业事业单位、社会力量投资建设公共停车场按规定给予优惠。 -/
def qualifiesForParkingPreference (institutionalInvestor socialInvestor buildsPublicParking : Bool) : Bool :=
  (institutionalInvestor || socialInvestor) && buildsPublicParking

theorem qualifiesForParkingPreferenceRule (institutionalInvestor socialInvestor buildsPublicParking : Bool) :
    qualifiesForParkingPreference institutionalInvestor socialInvestor buildsPublicParking = ((institutionalInvestor || socialInvestor) && buildsPublicParking) := by
  rfl

example : qualifiesForParkingPreference false true true = true := by decide
example : qualifiesForParkingPreference false false false = false := by decide

/- 原文
第八条　任何单位或者个人有权对违反本条例的行为进行举报或者投诉，接到举报或者投诉的有关部门应当及时调查处理并反馈处理意见。
-/

/- 受理举报投诉。有关部门接到举报或者投诉应及时调查处理并反馈处理意见。 -/
def satisfiesComplaintProcedure (receivedReport receivedComplaint investigatedPromptly gaveFeedback : Bool) : Bool :=
  !(receivedReport || receivedComplaint) || (investigatedPromptly && gaveFeedback)

theorem satisfiesComplaintProcedureRule (receivedReport receivedComplaint investigatedPromptly gaveFeedback : Bool) :
    satisfiesComplaintProcedure receivedReport receivedComplaint investigatedPromptly gaveFeedback = (!(receivedReport || receivedComplaint) || (investigatedPromptly && gaveFeedback)) := by
  rfl

example : satisfiesComplaintProcedure false false false false = true := by decide
example : satisfiesComplaintProcedure false true false false = false := by decide

/- 原文
第十八条　公安交通管理部门根据道路交通状况和有关单位、市民的意见，在道路畅通的前提下，可以在非主要道路依法设置或者撤除道路临时停车泊位。
-/

/- 道路泊位管理。公安交通管理部门须在道路畅通前提下，依据交通状况和意见在非主要道路依法设置或撤除临时泊位。 -/
def mayAdjustRoadParking (nonMajorRoad trafficUnobstructed consideredTrafficAndOpinions lawfulProcedure : Bool) : Bool :=
  nonMajorRoad && trafficUnobstructed && consideredTrafficAndOpinions && lawfulProcedure

theorem mayAdjustRoadParkingRule (nonMajorRoad trafficUnobstructed consideredTrafficAndOpinions lawfulProcedure : Bool) :
    mayAdjustRoadParking nonMajorRoad trafficUnobstructed consideredTrafficAndOpinions lawfulProcedure = (nonMajorRoad && trafficUnobstructed && consideredTrafficAndOpinions && lawfulProcedure) := by
  rfl

example : mayAdjustRoadParking true true true true = true := by decide
example : mayAdjustRoadParking false false false false = false := by decide

/- 原文
第二十七条　举办重大活动或者发生紧急情况，公共停车场不能满足停车需求的，公安交通管理部门应当制定机动车疏导方案，可以设置临时停车区域，也可以协调停车场经营者或者公共建筑场地的管理单位提供停车位。
举办重大活动时，承办者应当提前协调活动举办场所以及周边停车场经营者提供停车服务，并向公安交通管理部门备案。
-/

/- 重大活动承办者义务。重大活动承办者须提前协调停车服务并向公安交通管理部门备案。 -/
def satisfiesEventParkingProcedure (majorEvent coordinatedParkingInAdvance filedWithTrafficAuthority : Bool) : Bool :=
  !majorEvent || (coordinatedParkingInAdvance && filedWithTrafficAuthority)

theorem satisfiesEventParkingProcedureRule (majorEvent coordinatedParkingInAdvance filedWithTrafficAuthority : Bool) :
    satisfiesEventParkingProcedure majorEvent coordinatedParkingInAdvance filedWithTrafficAuthority = (!majorEvent || (coordinatedParkingInAdvance && filedWithTrafficAuthority)) := by
  rfl

example : satisfiesEventParkingProcedure false false false = true := by decide
example : satisfiesEventParkingProcedure true false false = false := by decide

/- 原文
第三十二条　车辆停放人停放车辆应当遵守下列规定：
（一）服从管理人员引导，按照相关规定依位置、次序、方向停放；
（二）不得占用消防通道、盲道等设施；
（三）不得损坏停车场设施、设备；
（四）装载易燃易爆、有毒有害等危险化学品的车辆，应当停放在危化品专用停车场；
（五）按照机动车停放服务收费的相关规定交纳停车费；
（六）法律、法规规定的其他事项。
-/

/- 车辆停放行为。停车人须服从管理人员引导、按规定停放，并按收费规定交纳应付停车费。 -/
def compliesWithParkingConduct (followedDirections parkedAsPrescribed paidRequiredFee : Bool) : Bool :=
  followedDirections && parkedAsPrescribed && paidRequiredFee

theorem compliesWithParkingConductRule (followedDirections parkedAsPrescribed paidRequiredFee : Bool) :
    compliesWithParkingConduct followedDirections parkedAsPrescribed paidRequiredFee = (followedDirections && parkedAsPrescribed && paidRequiredFee) := by
  rfl

example : compliesWithParkingConduct true true true = true := by decide
example : compliesWithParkingConduct false false false = false := by decide

/- 原文
第四十一条　违反本条例第三十一条第一款、第三款规定，利用免费的道路临时停车泊位收取费用，设置、毁损、撤除道路临时停车泊位，将道路临时停车泊位据为己用，设置地桩、地锁或者其他障碍物，由县（区）公安交通管理部门责令限期改正；逾期未改正，违反治安管理处罚法的，由公安机关依法查处。
-/

/- 道路临时泊位违法收费的改正。利用免费的道路临时停车泊位收取费用的，由县（区）公安交通管理部门责令限期改正。 -/
def requiresParkingFeeCorrection (freeTemporaryRoadSpace collectedFee : Bool) : Bool :=
  freeTemporaryRoadSpace && collectedFee

theorem requiresParkingFeeCorrectionRule (freeTemporaryRoadSpace collectedFee : Bool) :
    requiresParkingFeeCorrection freeTemporaryRoadSpace collectedFee = (freeTemporaryRoadSpace && collectedFee) := by
  rfl

example : requiresParkingFeeCorrection true true = true := by decide
example : requiresParkingFeeCorrection false false = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市机动车停车场管理条例»
