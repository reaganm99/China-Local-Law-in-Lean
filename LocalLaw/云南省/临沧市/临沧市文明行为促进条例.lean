import Std

/- 《临沧市文明行为促进条例》
临沧市人民代表大会常务委员会 · 索引公布日 2025-09-28，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市文明行为促进条例»

/- 原文
第四条　市、县（区）精神文明建设工作机构统筹推进本行政区域内文明行为促进工作，具体负责本行政区域内文明行为促进工作的指导、组织、协调、督促检查等。
-/

/- 文明行为促进工作的机构和属地。市级或县（区）级精神文明建设工作机构负责本行政区域内的指导、组织、协调及督促检查。 -/
def handlesCivilizationWork (municipalInstitution countyOrDistrictInstitution withinJurisdiction : Bool) : Bool :=
  (municipalInstitution || countyOrDistrictInstitution) && withinJurisdiction

theorem civilization_duties_require_local_jurisdiction (municipalInstitution countyOrDistrictInstitution : Bool) :
    handlesCivilizationWork municipalInstitution countyOrDistrictInstitution false = false := by
  simp [handlesCivilizationWork]

example : handlesCivilizationWork false true true = true := rfl
example : handlesCivilizationWork false false true = false := rfl

/- 原文
第十一条　倡导、遵守下列社区文明行为规范：
（一）配合社区工作者、物业服务机构依法依规开展服务和管理工作，参与社区公益活动，共建文明社区；
（二）不私搭乱建，不私拉电线、网线，不向建筑物外抛掷物品，不在建筑物的阳台外、窗外等公共空间吊挂物品，不在公共区域堆放杂物、晾晒衣物、饲养畜禽、种植花草和农作物；
（三）规范停放车辆，不在绿地、他人依法拥有独立使用权的车位和车库门口停车，不设置车挡、地锁或者其他障碍物占用公共停车泊位，不占用消防车通道、疏散通道、安全出口、盲道，不妨碍道路通行；
（四）电动车不进入电梯并在指定区域充电；
（五）装修房屋或者进行娱乐、健身等活动不影响他人正常学习、生活。
-/

/- 社区公益及服务管理配合。第一项并列倡导配合社区工作者及物业服务机构依法依规开展工作和参与社区公益活动。 -/
def followsCommunityParticipationStandard (cooperatesWithCommunityWorkers cooperatesWithLawfulPropertyServices joinsPublicWelfare : Bool) : Bool :=
  cooperatesWithCommunityWorkers && cooperatesWithLawfulPropertyServices && joinsPublicWelfare

theorem community_standard_requires_property_cooperation (cooperatesWithCommunityWorkers joinsPublicWelfare : Bool) :
    followsCommunityParticipationStandard cooperatesWithCommunityWorkers false joinsPublicWelfare = false := by
  simp [followsCommunityParticipationStandard]

example : followsCommunityParticipationStandard true true true = true := rfl
example : followsCommunityParticipationStandard true true false = false := rfl

/- 原文
第十四条　倡导、遵守下列维护医疗秩序行为规范：
（一）尊重医务人员，遵守诊疗秩序，配合诊疗活动；
（二）恪守医德，尊重患者，保障患者权益，保护患者隐私；
（三）强化医患沟通，通过合法途径解决医患纠纷。
-/

/- 医患纠纷的处理途径。第三项倡导强化医患沟通，并通过合法途径解决医患纠纷。 -/
def followsDisputeResolutionStandard (improvesCommunication usesLawfulChannel : Bool) : Bool :=
  improvesCommunication && usesLawfulChannel

theorem dispute_standard_requires_lawful_channel (improvesCommunication : Bool) :
    followsDisputeResolutionStandard improvesCommunication false = false := by
  simp [followsDisputeResolutionStandard]

example : followsDisputeResolutionStandard true true = true := rfl
example : followsDisputeResolutionStandard false true = false := rfl

/- 原文
第十五条　倡导、遵守下列文明出行行为规范：
（一）驾乘机动车礼让行人，文明使用车灯，不乱鸣喇叭和随意变更车道、调头，不向车窗外抛洒物品，通过积水、泥泞、易扬尘等路段减速慢行；
（二）行人不随意横穿道路、翻越或者倚坐道路隔离设施，通过交叉路口或者人行横道时不使用移动电话、不浏览电子设备；
（三）乘坐公共交通工具自觉排队，先下后上，主动为老、弱、病、残、孕、携带婴幼儿和其他有需要的乘客让座，不得霸座或者强迫他人让座；
（四）骑乘摩托车、电动自行车佩戴安全头盔，不加装遮阳伞、雨棚等妨碍安全行车的装置；
（五）规范使用共享交通工具，不损毁、污染，不乱停乱放；
（六）公交车、出租车（含网约车）驾驶员应当规范停靠、文明待客，不甩客、欺客、宰客、拒载；
（七）按照规定使用机动车音响器材、喇叭等声响装置，不以轰鸣、疾驶等方式驾驶。
-/

/- 乘坐公共交通工具的排队和让座秩序。第三项要求自觉排队、先下后上、主动向有需要的乘客让座，并且不霸座、不强迫他人让座。 -/
def followsTransitPassengerStandard (queues alightingFirst offersSeatWhenNeeded occupiesAnothersSeat coercesSeatYielding : Bool) : Bool :=
  queues && alightingFirst && offersSeatWhenNeeded && !occupiesAnothersSeat && !coercesSeatYielding

theorem transit_standard_excludes_coerced_seat_yielding (queues alightingFirst offersSeatWhenNeeded occupiesAnothersSeat : Bool) :
    followsTransitPassengerStandard queues alightingFirst offersSeatWhenNeeded occupiesAnothersSeat true = false := by
  simp [followsTransitPassengerStandard]

example : followsTransitPassengerStandard true true true false false = true := rfl
example : followsTransitPassengerStandard true false true false false = false := rfl

/- 原文
第十七条　倡导、遵守下列网络文明行为规范：
（一）文明上网，抵制网络谣言和不良信息；
（二）文明互动，理性表达，拒绝网络暴力；
（三）传播正能量，弘扬真善美，共建清朗网络空间。
-/

/- 网络互动规范。第二项将文明互动、理性表达和拒绝网络暴力列为并列要求。 -/
def followsOnlineInteractionStandard (civilInteraction rationalExpression rejectsOnlineAbuse : Bool) : Bool :=
  civilInteraction && rationalExpression && rejectsOnlineAbuse

theorem online_interaction_requires_rejecting_abuse (civilInteraction rationalExpression : Bool) :
    followsOnlineInteractionStandard civilInteraction rationalExpression false = false := by
  simp [followsOnlineInteractionStandard]

example : followsOnlineInteractionStandard true true true = true := rfl
example : followsOnlineInteractionStandard true false true = false := rfl

/- 原文
第二十二条　倡导和鼓励下列社会互助文明行为：
（一）见义勇为、救死扶伤、紧急救助、扶弱济困；
（二）无偿献血，依法自愿捐献造血干细胞、遗体及人体组织器官；
（三）参加扶老、助残、救孤、恤病、优抚、助学、赈灾等慈善公益活动；
（四）参与社会治理、环境保护、社区建设等志愿服务活动。
-/

/- 列举的社会互助志愿服务。第四项列举社会治理、环境保护和社区建设等志愿服务作为倡导和鼓励的社会互助行为。 -/
def isListedVolunteerService (socialGovernance environmentalProtection communityBuilding : Bool) : Bool :=
  socialGovernance || environmentalProtection || communityBuilding

theorem environmental_volunteering_is_listed (socialGovernance communityBuilding : Bool) :
    isListedVolunteerService socialGovernance true communityBuilding = true := by
  simp [isListedVolunteerService]

example : isListedVolunteerService false false true = true := rfl
example : isListedVolunteerService false false false = false := rfl

/- 原文
第二十九条　机场、车站、政务大厅、医疗机构、大型商场、旅游景区等公共场所应当按照规定配备母婴室，设置无障碍通道、无障碍厕位等便利设施。
-/

/- 公共场所便利设施。适用规定的公共场所应按规定配备母婴室，设置无障碍通道和无障碍厕位等设施。 -/
def meetsListedPublicFacilityRequirements (coveredPublicPlace nursingRoom accessibleRoute accessibleToilet : Bool) : Bool :=
  !coveredPublicPlace || (nursingRoom && accessibleRoute && accessibleToilet)

theorem public_facilities_require_accessible_toilet (nursingRoom accessibleRoute : Bool) :
    meetsListedPublicFacilityRequirements true nursingRoom accessibleRoute false = false := by
  simp [meetsListedPublicFacilityRequirements]

example : meetsListedPublicFacilityRequirements true true true true = true := rfl
example : meetsListedPublicFacilityRequirements true true false true = false := rfl

end LocalLaw.«云南省».«临沧市».«临沧市文明行为促进条例»
