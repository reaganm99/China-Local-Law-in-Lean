import Std

/- 《那曲市文明行为促进条例》
那曲市人民代表大会常务委员会 · 索引公布日 2024-09-30，施行日 2024-09-30
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
-/

namespace LocalLaw.«西藏自治区».«那曲市».«那曲市文明行为促进条例»

/- 原文
第九条　公民应当遵守下列公共环境卫生文明行为规范：
（一）积极参加爱国卫生运动，爱护市容环境，维护市容整洁，严格遵守垃圾分类规定，在指定的地点分类投放垃圾，不乱扔垃圾、杂物，不随地吐痰、便溺；
（二）不放任牦牛等家畜家禽在建成区街道上散游；
（三）不在禁止吸烟的场所吸烟，在非禁止吸烟场所吸烟时合理避开他人；
（四）履行传染病防治相关义务，主动配合执行预防、控制以及应急措施，如实提供有关情况；
（五）不在树木、地面、建（构）筑物和其他公共设施上乱刻画、乱涂写、乱张贴；不在城镇建（构）筑物临街外墙面晾晒、吊挂影响市容市貌的物品；
（六）不向河流、水库、池塘等水体及其沿岸倾倒、丢弃废弃物、病死畜禽；
（七）不在禁止区域内露天烧烤、焚烧废纸、垃圾或者其他废弃物；
（八）按规定燃放烟花爆竹；
（九）文明如厕，保持公共厕所干净卫生；
（十）法律法规规定的其他公共环境卫生文明行为规范。
-/

/- 公共环境卫生中的日常行为。分类并在指定地点投放垃圾，不乱丢杂物、不随地吐痰或便溺、不放任家畜家禽在建成区街道散游，并遵守吸烟、涂写张贴、临街吊挂、向水体与岸边丢弃普通废弃物、禁区露天烧烤焚烧及如厕卫生等规范。 -/
structure PublicHygiene where
  joinsPatrioticHealthCampaign : Bool
  protectsAndMaintainsCityAppearance : Bool
  sortsWasteAsRequired : Bool
  usesDesignatedLocation : Bool
  noLitterSpittingOrPublicExcretion : Bool
  noRoamingLivestockOnBuiltUpStreets : Bool
  noSmokingInProhibitedArea : Bool
  reasonablyAvoidsOthersWhenSmoking : Bool
  noUnauthorizedMarkingOrPosting : Bool
  noStreetFacingHangingDetrimentalToAppearance : Bool
  noOrdinaryWasteDiscardedInWaterOrAlongBanks : Bool
  noOutdoorGrillingOrWasteBurningInProhibitedAreas : Bool
  usesPublicToiletsCivillyAndKeepsThemClean : Bool
  observesOtherApplicableRules : Bool

def ordinaryPublicHygiene (a : PublicHygiene) : Bool :=
  a.joinsPatrioticHealthCampaign && a.protectsAndMaintainsCityAppearance &&
    a.sortsWasteAsRequired && a.usesDesignatedLocation && a.noLitterSpittingOrPublicExcretion &&
    a.noRoamingLivestockOnBuiltUpStreets && a.noSmokingInProhibitedArea &&
    a.reasonablyAvoidsOthersWhenSmoking && a.noUnauthorizedMarkingOrPosting &&
    a.noStreetFacingHangingDetrimentalToAppearance &&
    a.noOrdinaryWasteDiscardedInWaterOrAlongBanks && a.noOutdoorGrillingOrWasteBurningInProhibitedAreas &&
    a.usesPublicToiletsCivillyAndKeepsThemClean && a.observesOtherApplicableRules

theorem sorting_requires_designated_location (a : PublicHygiene)
    (h : a.usesDesignatedLocation = false) : ordinaryPublicHygiene a = false := by
  simp [ordinaryPublicHygiene, h]
example : ordinaryPublicHygiene
    ⟨true, true, true, true, true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : ordinaryPublicHygiene
    ⟨true, true, true, false, true, true, true, true, true, true, true, true, true, true⟩ = false := by decide

/- 原文
第十条　公民应当遵守下列文明生活行为规范：
（一）文明用餐，提倡使用公筷公勺、消毒餐具，不劝酒、不拼酒、不酗酒，珍惜粮食，杜绝粮食和食物浪费；
（二）咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时应当科学佩戴口罩；
（三）遵守饲养宠物的相关规定，定期为饲养宠物接种狂犬病疫苗及其他免疫疫苗，不虐待、遗弃宠物，携带宠物出户时，应当束链牵领或者采取其他约束措施，主动避让他人，及时清理宠物粪便；
（四）抵制黄赌毒、封建迷信、邪教等活动；
（五）低碳生活、绿色出行，节约油、水、电、气等公共资源，优先选择步行或者乘坐公共交通工具出行；
（六）法律法规规定的其他文明生活行为规范。
-/

/- 文明生活中的日常行为。遵守文明用餐、节约粮食、宠物日常管理及节约资源等规范。带宠物出户时可束链牵领或采取其他约束措施，并主动避让他人、及时清理宠物粪便。 -/
def civilDining (civilMeal noPressuringCompetingOrAlcoholAbuse conservesFood : Bool) : Bool :=
  civilMeal && noPressuringCompetingOrAlcoholAbuse && conservesFood
def civilPetOuting (leashed alternativeRestraint yields cleansUp : Bool) : Bool :=
  (leashed || alternativeRestraint) && yields && cleansUp
def lowCarbonLiving (conservesOilWaterPowerGas prioritizesWalkingOrTransit : Bool) : Bool :=
  conservesOilWaterPowerGas && prioritizesWalkingOrTransit
theorem restraint_does_not_replace_yielding (a b c : Bool) :
    civilPetOuting a b false c = false := by
  simp [civilPetOuting]
example : civilPetOuting false true true true = true := by decide
example : civilPetOuting true false true false = false := by decide

/- 原文
第十一条　公民应当遵守下列文明出行行为规范：
（一）驾驶机动车时，应当让行执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆，礼让军车、校车；通过人行横道时，礼让行人，行经积水路段时，减速慢行；不随意变道、穿插、超车、停车，不拨打接听手持电话、观看视频，不向车外抛撒物品；
（二）机动车和非机动车按照规定有序停放，不占用盲道、人行道和消防、医疗急救等通道；
（三）乘坐公共交通工具时，不干扰驾驶人安全行车，有序上下车，不抢座、霸座，主动为老、弱、病、残、孕、幼等有需要的乘客让座，不食用具有特殊气味或者刺激性气味食物；
（四）驾驶非机动车在道路上行驶应当遵守有关交通安全的规定。非机动车应当在非机动车道内行驶，在没有非机动车道的道路上，应当靠车行道的右侧行驶；
（五）机动车驾驶人及乘车人下车时，应当观察车辆侧方和后方通行状况，避免妨碍他人通行，不随意横穿道路、不跨越道路隔离设施；
（六）行人通过路口或者横过道路，走人行横道或者过街设施，通过有交通信号灯的人行横道按照交通信号灯指示通行；通过没有交通信号灯、人行横道的路口，或者在没有过街设施的路段横过道路，应当在确认安全后通过；不得停留、嬉闹，不随意横穿道路、翻越道路隔离设施，遇车辆礼让时迅速安全通过；
（七）使用共享交通工具及相关设施时，遵守有关规定，爱护车辆及设施，使用后规范有序停放；
（八）法律法规规定的其他文明出行行为规范。
-/

/- 文明出行。对驾驶机动车、有序停车、乘坐公共交通、驾驶非机动车、下车、步行过街、使用共享交通工具及法律法规规定的其他文明出行行为分别适用其规范。 -/
structure TravelConduct where
  yieldsToEmergencyAndCourtesyVehicles : Bool
  yieldsAtCrossingsAndSlowsAtStandingWater : Bool
  noArbitraryManeuversHandheldCallsVideosOrDiscarding : Bool
  parksInOrderWithoutBlockingReservedRoutes : Bool
  transitBoardingOrderedWithoutDistractingDriver : Bool
  noSeatGrabbingAndYieldsSeatsWhenNeeded : Bool
  avoidsStrongSmellingFoodOnTransit : Bool
  followsOtherCycleSafetyRules : Bool
  cycleLaneExists : Bool
  ridesInCycleLane : Bool
  ridesOnRight : Bool
  checksSideAndRearWhenAlightingAndDoesNotObstruct : Bool
  followsPedestrianCrossingAndSignalRules : Bool
  confirmsSafetyWhenRequiredBeforeCrossing : Bool
  crossesWithoutLoiteringPlayingUnsafeCrossingOrClimbingBarriers : Bool
  crossesPromptlyAndSafelyWhenVehicleYields : Bool
  usesAndParksSharedVehiclesProperly : Bool
  observesOtherApplicableRules : Bool
def cycleRouteCompliant (obeysRules laneExists inLane onRight : Bool) : Bool :=
  obeysRules && (if laneExists then inLane else onRight)
def civilTravel (a : TravelConduct) : Bool :=
  a.yieldsToEmergencyAndCourtesyVehicles && a.yieldsAtCrossingsAndSlowsAtStandingWater &&
    a.noArbitraryManeuversHandheldCallsVideosOrDiscarding && a.parksInOrderWithoutBlockingReservedRoutes &&
    a.transitBoardingOrderedWithoutDistractingDriver && a.noSeatGrabbingAndYieldsSeatsWhenNeeded &&
    a.avoidsStrongSmellingFoodOnTransit &&
    cycleRouteCompliant a.followsOtherCycleSafetyRules a.cycleLaneExists a.ridesInCycleLane a.ridesOnRight &&
    a.checksSideAndRearWhenAlightingAndDoesNotObstruct && a.followsPedestrianCrossingAndSignalRules &&
    a.confirmsSafetyWhenRequiredBeforeCrossing &&
    a.crossesWithoutLoiteringPlayingUnsafeCrossingOrClimbingBarriers &&
    a.crossesPromptlyAndSafelyWhenVehicleYields &&
    a.usesAndParksSharedVehiclesProperly && a.observesOtherApplicableRules
theorem right_side_required_without_cycle_lane (a b : Bool) :
    cycleRouteCompliant a false b false = false := by
  simp [cycleRouteCompliant]
example : cycleRouteCompliant true false false true = true := by decide
example : cycleRouteCompliant true true false true = false := by decide

/- 原文
第十六条　公民应当遵守下列网络文明行为规范：
（一）保护他人隐私，不通过发帖、评论等方式损害他人合法权益；
（二）遵守网络行为规范，维护网络安全和网络秩序，不编造、散布虚假信息，不浏览、不转发不良信息，自觉抵制境外非法网络群组；
（三）不拨打骚扰电话，不发送骚扰信息；
（四）不发表有损英雄、模范人物形象的言论；
（五）法律法规规定的其他网络文明行为规范。
-/

/- 网络文明。遵守保护隐私及合法权益、维护网络秩序、禁止虚假信息及骚扰等规范。 -/
structure OnlineConduct where
  protectsPrivacyAndRights : Bool
  followsOnlineRulesAndMaintainsSecurityAndOrder : Bool
  avoidsFabricatingOrSpreadingFalseInformation : Bool
  avoidsViewingOrSharingImproperInformation : Bool
  resistsOverseasIllegalOnlineGroups : Bool
  noHarassingCalls : Bool
  noHarassingMessages : Bool
  noRemarksHarmingHeroesOrRoleModels : Bool
  observesOtherApplicableRules : Bool
def civilOnlineConduct (a : OnlineConduct) : Bool :=
  a.protectsPrivacyAndRights && a.followsOnlineRulesAndMaintainsSecurityAndOrder &&
    a.avoidsFabricatingOrSpreadingFalseInformation && a.avoidsViewingOrSharingImproperInformation &&
    a.resistsOverseasIllegalOnlineGroups && a.noHarassingCalls && a.noHarassingMessages &&
    a.noRemarksHarmingHeroesOrRoleModels && a.observesOtherApplicableRules
theorem either_harassment_channel_fails (a : OnlineConduct)
    (h : a.noHarassingCalls = false ∨ a.noHarassingMessages = false) :
    civilOnlineConduct a = false := by
  rcases h with h | h <;> simp [civilOnlineConduct, h]
example : civilOnlineConduct ⟨true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : civilOnlineConduct ⟨true, true, true, true, true, true, false, true, true⟩ = false := by decide

/- 原文
第十八条　本市鼓励实施以下文明行为：
（一）采取合法、适当方式，实施与自身能力相符的见义勇为行为；
（二）开展扶贫、济困、助残、救灾等慈善公益活动；
（三）自愿捐献造血干细胞、遗体、遗体器官，无偿献血；
（四）参加各类志愿服务组织，参与多样性志愿服务活动；
（五）具备救护技能的公民对需要急救的人员实施现场紧急救助；
（六）其他应当鼓励实施的文明行为。
-/

/- 公益类文明行为的鼓励。依法适当且量力的见义勇为、慈善公益与志愿服务属于鼓励行为。 -/
inductive PublicServiceActivity where
  | bravery (lawful appropriate withinCapacity : Bool)
  | charity | volunteerService | other (otherwiseEncouraged : Bool)
def encouragedPublicService : PublicServiceActivity → Bool
  | .bravery lawful appropriate withinCapacity => lawful && appropriate && withinCapacity
  | .charity | .volunteerService => true
  | .other otherwiseEncouraged => otherwiseEncouraged
theorem bravery_condition_requires_appropriate_capacity (a b : Bool) :
    encouragedPublicService (.bravery a b false) = false := by
  simp [encouragedPublicService]
example : encouragedPublicService .volunteerService = true := by decide
example : encouragedPublicService (.bravery false true true) = false := by decide

end LocalLaw.«西藏自治区».«那曲市».«那曲市文明行为促进条例»
