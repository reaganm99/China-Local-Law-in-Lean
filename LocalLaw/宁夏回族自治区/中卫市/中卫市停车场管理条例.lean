import Std

/- 《中卫市停车场管理条例》
中卫市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«中卫市停车场管理条例»

/- 原文
第二条　本市行政区域内的城市规划区以及实行城市化管理区域内停车场的规划、建设、使用及其监督管理等，适用本条例。
公共交通、大型客货运输、危险化学品运输等车辆停车场的规划、建设、使用及监督管理，按照国家、自治区相关规定执行。
-/

/- 一般适用范围。本市城市规划区或城市化管理区域的一般停车场管理纳入本条例，另行执行相关规定的专项停车场除外。 -/
def generalParkingScope (inCity planningArea urbanManagement specialParking : Bool) : Bool :=
  inCity && (planningArea || urbanManagement) && !specialParking

theorem generalParkingScopeBoundary : generalParkingScope true false true false = true ∧ generalParkingScope true false true true = false := by decide

example : generalParkingScope true false true false = true := generalParkingScopeBoundary.1
example : generalParkingScope true false true true = false := generalParkingScopeBoundary.2

/- 原文
第十六条　居民住宅区、商业街区等停车供需矛盾突出区域的周边道路，具备节假日、夜间等时段停车条件的，公安交管部门可以设置限定时段道路内停车泊位，并在现场公示停放路段、停放时段等内容。
-/

/- 限定时段道路泊位。周边道路同时符合供需矛盾突出和分时停车条件时，公安交管部门可设限定时段泊位并现场公示。 -/
def mayDesignateTimedParking (nearDemandConflict timeSlotSuitable : Bool) : Bool :=
  nearDemandConflict && timeSlotSuitable

theorem mayDesignateTimedParkingBoundary : mayDesignateTimedParking true true = true ∧ mayDesignateTimedParking false true = false := by decide

example : mayDesignateTimedParking true true = true := mayDesignateTimedParkingBoundary.1
example : mayDesignateTimedParking false true = false := mayDesignateTimedParkingBoundary.2

/- 原文
第十七条　居民住宅区门口、公共交通换乘站点、医院、学校、公共厕所以及其他临街公共服务单位等停车需求集中的地段，公安交管部门应当根据道路交通状况设置机动车临停快走泊位。
新建交通客运换乘场站、医院、学校及其他客流集中的公共场所，应当在项目用地内设置落客区，便于机动车临时停靠上下乘客。
-/

/- 项目用地落客区。新建且属于规定的客流集中公共场所时，应在项目用地内设落客区。 -/
def requiresOnsiteDropoff (newConstruction coveredPublicVenue : Bool) : Bool :=
  newConstruction && coveredPublicVenue

theorem requiresOnsiteDropoffBoundary : requiresOnsiteDropoff true true = true ∧ requiresOnsiteDropoff false true = false := by decide

example : requiresOnsiteDropoff true true = true := requiresOnsiteDropoffBoundary.1
example : requiresOnsiteDropoff false true = false := requiresOnsiteDropoffBoundary.2

/- 原文
第十八条　居民住宅区现有停车场不能满足业主停车需要的，经业主依法共同决定，可以在共有部分的场地、内部道路施划停车位，但不得影响消防安全、妨碍居民通行以及擅自占用绿化用地等。
-/

/- 共有部分停车位。停车不足且业主依法共同决定，并满足消防、通行和绿地要求，方可在共有部分施划。 -/
def mayMarkCommonParking (insufficient lawfulJointDecision fireSafe passageClear noUnauthorizedGreenUse : Bool) : Bool :=
  insufficient && lawfulJointDecision && fireSafe && passageClear && noUnauthorizedGreenUse

theorem mayMarkCommonParkingBoundary : mayMarkCommonParking true true true true true = true ∧ mayMarkCommonParking true false true true true = false := by decide

example : mayMarkCommonParking true true true true true = true := mayMarkCommonParkingBoundary.1
example : mayMarkCommonParking true false true true true = false := mayMarkCommonParkingBoundary.2

/- 原文
第二十三条　市、县（区）人民政府住房和城乡建设部门应当会同城市管理、公安交管、交通运输等部门建设统一的智慧停车管理服务系统，推行智能化管理，收集、掌握机动车停车场信息，并向社会实时公布停车场分布位置、泊位数量、使用状况和收费标准等。
公共停车场、向社会提供停车服务的专用停车场的经营管理者将停车数据信息接入智慧停车管理服务系统。相关单位应当对收集到的信息依法保密。
-/

/- 停车数据接入。公共停车场和向社会提供停车服务的专用停车场经营管理者应接入停车数据。 -/
def mustConnectParkingData (publicLot dedicatedLot servesPublic : Bool) : Bool :=
  publicLot || (dedicatedLot && servesPublic)

theorem mustConnectParkingDataBoundary : mustConnectParkingData false true true = true ∧ mustConnectParkingData false true false = false := by decide

example : mustConnectParkingData false true true = true := mustConnectParkingDataBoundary.1
example : mustConnectParkingData false true false = false := mustConnectParkingDataBoundary.2

/- 原文
第二十九条　居民住宅区建筑区划内，规划用于停放车辆的车位、车库应当首先满足业主的需要，尚未出售的优先出租给本居民住宅区的业主停放车辆。
-/

/- 未售车位出租顺序。住宅建筑区划内规划停车的未售车位或车库，优先出租给本小区业主停车。 -/
def ownerRentalPriority (plannedResidentialParking unsold localOwnerParking : Bool) : Bool :=
  plannedResidentialParking && unsold && localOwnerParking

theorem ownerRentalPriorityBoundary : ownerRentalPriority true true true = true ∧ ownerRentalPriority true false true = false := by decide

example : ownerRentalPriority true true true = true := ownerRentalPriorityBoundary.1
example : ownerRentalPriority true false true = false := ownerRentalPriorityBoundary.2

/- 原文
第三十三条　禁止单位或者个人在免费公共停车场、道路内停车泊位长时间停放车辆，具体限定时段由市、县（区）人民政府根据城市管理实际情况设定并公示。
对超过规定时段占用免费公共停车场、道路内停车泊位的车辆，由城市管理部门联合公安交管部门依法处理。
-/

/- 超时占用处理。超过政府公示规定时段占用免费公共停车场或道路泊位，由城管联合公安交管依法处理。 -/
def jointParkingEnforcement (freePublicLot roadSpace : Bool) (parked allowed : Nat) : Bool :=
  (freePublicLot || roadSpace) && decide (allowed < parked)

theorem jointParkingEnforcementBoundary : jointParkingEnforcement false true 61 60 = true ∧ jointParkingEnforcement false true 60 60 = false := by decide

example : jointParkingEnforcement false true 61 60 = true := jointParkingEnforcementBoundary.1
example : jointParkingEnforcement false true 60 60 = false := jointParkingEnforcementBoundary.2

end LocalLaw.«宁夏回族自治区».«中卫市».«中卫市停车场管理条例»
