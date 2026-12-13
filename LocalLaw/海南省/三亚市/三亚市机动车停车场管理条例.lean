import Std

/- 《三亚市机动车停车场管理条例》
三亚市人民代表大会常务委员会 · 索引公布日 2022-01-06，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市机动车停车场管理条例»

/- 原文
第一条　为了加强机动车停车场的规划和建设，规范机动车停车场的使用和管理，促进城市交通协调发展，营造与海南自由贸易港建设相适应的人居环境，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》《海南省实施<中华人民共和国道路交通安全法>办法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。将停车管理的立法目的表示为规划建设、使用管理、交通协调和人居环境四个维度。 -/
def parkingPurpose (betterPlanningAndConstruction regulatedUseAndManagement coordinatedTraffic suitableLivingEnvironment : Bool) : Bool :=
  betterPlanningAndConstruction && regulatedUseAndManagement && coordinatedTraffic && suitableLivingEnvironment

theorem parkingPurposeRequiresBetterPlanningAndConstruction (betterPlanningAndConstruction regulatedUseAndManagement coordinatedTraffic suitableLivingEnvironment : Bool)
    (h : parkingPurpose betterPlanningAndConstruction regulatedUseAndManagement coordinatedTraffic suitableLivingEnvironment = true) : betterPlanningAndConstruction = true := by
  cases betterPlanningAndConstruction <;> simp [parkingPurpose] at h ⊢

example : parkingPurpose true true true true = true := by decide
example : parkingPurpose false true true true = false := by decide

/- 原文
第二条　本市行政区域内机动车停车场的规划、建设、使用和管理等活动，适用本条例。
本条例所称机动车停车场（以下简称停车场），是指提供机动车停放服务的露天或者室内场所，包括公共停车场、专用停车场、临时停车场和道路临时停车泊位。其中，公共停车场是指在城市道路范围外为社会公众提供机动车停放服务的场所；专用停车场是指在城市道路范围外为本单位人员、本居住区业主或者其他特定人员提供机动车停放服务的场所；临时停车场是指在城市道路范围外临时设置的提供机动车停放服务的场所；道路临时停车泊位是指在城市道路范围内施划的提供机动车临时停放服务的场所。
摩托车、电动摩托车、电动轻便摩托车等停放场所以及公共交通车辆、危险物品运输车辆等专用停放场所的规划、建设、使用和管理等活动，不适用本条例。
-/

/- 适用范围。以本市行政区域、停车场类型及明示例外判断规划、建设、使用或管理活动是否适用。 -/
inductive ParkingKind where
  | publicLot | dedicatedLot | temporaryLot | roadsideSpace

def parkingCovered (kind : Option ParkingKind) (inCity excludedUse : Bool) : Bool :=
  kind.isSome && inCity && !excludedUse

theorem roadSpaceCovered :
    parkingCovered (some .roadsideSpace) true false = true := by decide

example : parkingCovered (some .publicLot) true false = true := by decide
example : parkingCovered (some .dedicatedLot) true true = false := by decide
example : parkingCovered (some .temporaryLot) false false = false := by decide

/- 原文
第十七条　公共停车场、专用停车场应当符合以下规范和标准：
（一）按照有关规范和标准设置停车场的出入口；
（二）使用混凝土、沥青或者砂石等进行地面硬底化处理，并保持坚实、平整；
（三）采用地面停车形式的，以乔木、绿植作为与周边其他性质用地的隔离，在满足停车要求的条件下在停车场内种植乔木，形成树阵，创造绿荫停车环境；
（四）安装车轮定位器；
（五）按照国家标准设置交通标志，划定交通标线和泊位标线，对停车泊位实施编号管理；
（六）按照有关规范和标准配备通风、照明、排水等设施设备，并保障其正常使用；
（七）按照安全技术防范标准设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其安全运行；
（八）按照建设工程消防技术标准要求，配置消防设施设备，并保持消防通道畅通，保证消防车登高操作场地的正常使用；
（九）按照国家和省、市的有关规定，配建、加装一定比例的电动汽车充电基础设施或者预留充电条件，配套用电设备、线路应当符合相关技术规范，保证用电安全；
（十）按照规范设置停车场标志牌；
（十一）国家和省、市规定的其他规范和标准。
公共服务场所的公共停车场应当按照无障碍设施工程建设标准，在方便肢体残疾人通行的位置设立无障碍停车泊位，并设置显著标志标识。
-/

/- 设置标准节选。建模出入口、地面、车轮定位、标志标线及编号、通风照明排水、停车标志牌；未涵盖绿化、安防、消防、充电和其他标准。 -/
def basicParkingStandards (standardEntrances hardenedLevelSurface wheelStops trafficMarkingsAndNumbering workingUtilities parkingSign : Bool) : Bool :=
  standardEntrances && hardenedLevelSurface && wheelStops && trafficMarkingsAndNumbering && workingUtilities && parkingSign

theorem basicParkingStandardsRequiresStandardEntrances (standardEntrances hardenedLevelSurface wheelStops trafficMarkingsAndNumbering workingUtilities parkingSign : Bool)
    (h : basicParkingStandards standardEntrances hardenedLevelSurface wheelStops trafficMarkingsAndNumbering workingUtilities parkingSign = true) : standardEntrances = true := by
  cases standardEntrances <;> simp [basicParkingStandards] at h ⊢

example : basicParkingStandards true true true true true true = true := by decide
example : basicParkingStandards false true true true true true = false := by decide

/- 原文
第二十二条　公安机关交通管理部门施划道路临时停车泊位应当符合下列规范、标准和要求：
（一）保障道路交通有序、畅通；
（二）保障车辆、行人通行安全；
（三）保障周边居民生活秩序；
（四）停车泊位标志、标线清晰明确；
（五）国家和省、市规定的其他规范、标准和要求。
-/

/- 道路临时泊位施划标准。施划兼顾交通畅通、安全、生活秩序、标识及其他规范。 -/
def roadMarkingStandards (orderlyTraffic safePassage residentOrder clearMarks otherStandards : Bool) : Bool :=
  orderlyTraffic && safePassage && residentOrder && clearMarks && otherStandards

theorem roadMarkingStandardsRequiresOrderlyTraffic (orderlyTraffic safePassage residentOrder clearMarks otherStandards : Bool)
    (h : roadMarkingStandards orderlyTraffic safePassage residentOrder clearMarks otherStandards = true) : orderlyTraffic = true := by
  cases orderlyTraffic <;> simp [roadMarkingStandards] at h ⊢

example : roadMarkingStandards true true true true true = true := by decide
example : roadMarkingStandards false true true true true = false := by decide

/- 原文
第二十三条　下列道路、路段或者区域不得施划道路临时停车泊位：
（一）城市主干道、快速路的车行道，交叉路口、铁道路口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米范围内的路段；
（二）不能预留二米以上通道的人行道；
（三）消防通道、无障碍通道、医疗救护通道和大型公共建筑周围疏散通道；
（四）道路管线井盖设施周边一米范围内；
（五）公共汽车站、急救站、加油站、消防栓或者消防队（站）门前、紧急避难场地出入口以及距离上述地点三十米以内的路段；
（六）医院、学校、幼儿园、托儿所出入口两侧机动车道各五十米范围内，其他机关、团体、企事业单位和居住区出入口两侧各五米范围内；
（七）法律、法规规定不得施划道路临时停车泊位的其他道路、路段或者区域。
-/

/- 禁止施划区域节选。建模窄路、人行道、井盖及相关路段与出入口的距离条件。特殊道路地点本身、其他保护通道及法定禁设地点归入既有禁设条件。 -/
def roadsideBarred (alreadyBarred narrowRoad sidewalk : Bool)
    (widthCm passageCm : Nat)
    (distanceRoadFeatures distanceManhole distanceServices
      distanceSchoolOrHospitalSide distanceOtherEntranceSide : Nat) : Bool :=
  alreadyBarred || (narrowRoad && widthCm < 400) ||
    (sidewalk && passageCm < 200) || distanceRoadFeatures ≤ 5000 ||
    distanceManhole ≤ 100 || distanceServices ≤ 3000 ||
    distanceSchoolOrHospitalSide ≤ 5000 || distanceOtherEntranceSide ≤ 500

theorem sidewalkUnderTwoMetersBarred (passage a b c d e : Nat)
    (h : passage < 200) :
    roadsideBarred false false true 400 passage a b c d e = true := by
  simp [roadsideBarred, h]

example : roadsideBarred false false true 400 200 5001 101 3001 5001 501 = false := by decide
example : roadsideBarred false false true 400 199 5001 101 3001 5001 501 = true := by decide
example : roadsideBarred false true false 399 200 5001 101 3001 5001 501 = true := by decide
example : roadsideBarred false false false 400 200 5001 100 3001 5001 501 = true := by decide

/- 原文
第二十六条　公安机关交通管理部门可以在机场、客运港口、火车站、长途汽车客运站、中小学校、幼儿园、医院以及其他客流集中的公共场所周边道路，设置数量合理、短时免费的临停快走区域，用于车辆临时停靠上下乘客。
新建、改建、扩建前款所述公共场所的，建设单位应当预留临停快走区域。
-/

/- 临停快走区域。允许在指定公共场所周边道路为短时免费接送设置合理数量区域，并要求新建、改建、扩建该等场所时预留。 -/
inductive VenueWork where
  | build | remodel | expand | none
  deriving DecidableEq

def dropOffMayBeMarked (qualifyingNearbyRoad reasonableCount shortFreePickup : Bool) : Bool :=
  qualifyingNearbyRoad && reasonableCount && shortFreePickup

def reserveDropOff (qualifyingVenue : Bool) (work : VenueWork) : Bool :=
  qualifyingVenue && decide (work ≠ .none)

theorem qualifyingProjectReservesArea (work : VenueWork) (h : work ≠ .none) :
    reserveDropOff true work = true := by simp [reserveDropOff, h]

example : reserveDropOff true .expand = true := by decide
example : reserveDropOff true .none = false := by decide
example : dropOffMayBeMarked true true false = false := by decide

/- 原文
第二十七条　市交通运输主管部门应当会同市自然资源和规划、公安机关交通管理、发展改革、住房和城乡建设等部门和区人民政府，定期组织开展全市各类停车场资源普查，建立全市停车场基础数据库，并实时更新数据，相关单位和个人应当予以配合。
停车场基础数据库应当包含停车场的类型、位置、权属、泊位数量、使用期限、收费标准等信息。
-/

/- 基础数据库信息。数据库至少包含类型、位置、权属、泊位数量、期限和收费标准。 -/
def parkingDatabaseFields (typeRecorded locationRecorded ownershipRecorded countRecorded termRecorded feeRecorded : Bool) : Bool :=
  typeRecorded && locationRecorded && ownershipRecorded && countRecorded && termRecorded && feeRecorded

theorem parkingDatabaseFieldsRequiresTypeRecorded (typeRecorded locationRecorded ownershipRecorded countRecorded termRecorded feeRecorded : Bool)
    (h : parkingDatabaseFields typeRecorded locationRecorded ownershipRecorded countRecorded termRecorded feeRecorded = true) : typeRecorded = true := by
  cases typeRecorded <;> simp [parkingDatabaseFields] at h ⊢

example : parkingDatabaseFields true true true true true true = true := by decide
example : parkingDatabaseFields false true true true true true = false := by decide

/- 原文
第三十八条　车辆停放服务收费实行政府定价和市场调节价两种价格管理形式。列入海南省定价目录的停车场，其车辆停放服务收费实行政府定价；未列入海南省定价目录的停车场，其车辆停放服务收费实行市场调节价。
-/

/- 收费定价类别。按停车场是否列入海南省定价目录确定政府定价或市场调节。 -/
inductive ParkingPricing where
  | government | market
  deriving DecidableEq

def parkingPricing (listed : Bool) : ParkingPricing :=
  if listed then .government else .market

theorem listedLotsUseGovernmentPricing (listed : Bool) (h : listed = true) :
    parkingPricing listed = .government := by simp [parkingPricing, h]

example : parkingPricing true = .government := by decide
example : parkingPricing false ≠ .government := by decide

/- 原文
第三十九条　市发展改革部门应当会同市交通运输、公安机关交通管理等部门，按照合理补偿经营成本、依法纳税以及城市中心区域高于非中心区域、主干道高于非主干道、室内高于室外、交通繁忙区段高于外围区段、交通拥堵时段高于空闲时段等原则，制定车辆停放服务收费标准，经法定程序征求意见，并报市人民政府批准后公布实施。
市发展改革部门应当根据经济社会发展水平，对实行政府定价的停车场经营成本开展成本监审或者调查，并将成本监审或者调查结论作为调整车辆停放服务收费标准的依据。
道路临时停车泊位和政府全额投资建设的公共停车场、临时停车场的经营者收取的车辆停放服务费，扣除相关税费后全额上缴财政，实行收支两条线管理。
-/

/- 收费标准流程及收入管理。以收费标准制定原则、法定征求意见及市政府批准作为公布实施条件，并区分停车费上缴财政的范围。 -/
def feeStandardPublishable (followPricingPrinciples consulted approved : Bool) : Bool :=
  followPricingPrinciples && consulted && approved

def parkingRevenueRemitted (roadside publicOrTemporary fullyGovernmentFunded : Bool) : Bool :=
  roadside || (publicOrTemporary && fullyGovernmentFunded)

theorem feePublicationRequiresApproval (principles consulted : Bool) :
    feeStandardPublishable principles consulted false = false := by
  simp [feeStandardPublishable]

example : feeStandardPublishable true true true = true := by decide
example : feeStandardPublishable true true false = false := by decide
example : parkingRevenueRemitted true false false = true := by decide
example : parkingRevenueRemitted false true false = false := by decide

/- 原文
第四十二条　违反本条例第三十一条第二款、第三十七条第四款规定，单位或者个人未办理停车场经营手续而收取车辆停放服务费的，由综合行政执法部门依照《无证无照经营查处办法》的规定进行处罚。
违反本条例第三十二条第二项和第九项、第三十三条第二项和第七项规定，停车场经营者不按照规定明码标价或者不按照规定收取车辆停放服务费的，由综合行政执法部门依照有关价格法律、法规的规定进行处罚。
-/

/- 收费违法处罚路径。未经经营手续收费与违反明码标价或收费规定分别触发对应处罚依据。 -/
def unlicensedFeeRoute (feeCollected formalitiesComplete : Bool) : Bool :=
  feeCollected && !formalitiesComplete

def parkingPriceLawRoute (operator failedMarking improperFee : Bool) : Bool :=
  operator && (failedMarking || improperFee)

theorem completedFormalitiesExcludeUnlicensedFeeRoute (feeCollected : Bool) :
    unlicensedFeeRoute feeCollected true = false := by simp [unlicensedFeeRoute]

example : unlicensedFeeRoute true false = true := by decide
example : unlicensedFeeRoute true true = false := by decide
example : parkingPriceLawRoute true false true = true := by decide
example : parkingPriceLawRoute true false false = false := by decide

/- 原文
第四十七条　违反本条例规定的行为，本条例未设定处罚但是其他法律、法规已设定处罚的，依照有关法律、法规的规定处罚。
违反本条例规定的行为，构成治安管理处罚的，由公安机关依法处理；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。
-/

/- 兜底及其他责任。针对违反本条例的行为分别表示其他法规兜底处罚、治安处理、刑责及损害赔偿。 -/
def parkingFallback (violated localPenalty otherPenalty : Bool) : Bool :=
  violated && !localPenalty && otherPenalty

def parkingOtherLiability (violated publicOrder crime causedLoss : Bool) :
    Bool × Bool × Bool :=
  (violated && publicOrder, violated && crime, violated && causedLoss)

theorem penaltyAlreadySetBlocksFallback (violated otherPenalty : Bool) :
    parkingFallback violated true otherPenalty = false := by simp [parkingFallback]

example : parkingFallback true false true = true := by decide
example : parkingFallback true false false = false := by decide
example : parkingOtherLiability true false true true = (false, true, true) := by decide

end LocalLaw.«海南省».«三亚市».«三亚市机动车停车场管理条例»
