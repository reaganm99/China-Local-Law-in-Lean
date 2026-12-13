import Std

/- 《山南市文明行为促进条例》
山南市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市文明行为促进条例»

/- 原文
第二十四条　民政部门应当及时有效救助流浪乞讨人员，公安机关、城市管理等相关主管部门发现流浪乞讨人员，应当及时告知其到救助管理机构接受救助或护送其至救助管理机构。
-/

/- 流浪乞讨人员的救助和引导职责。民政部门应及时有效救助。相关主管部门发现流浪乞讨人员，应及时告知其到救助管理机构接受救助或护送其前往。 -/
def meetsCivilAffairsDuty (timely effective : Bool) : Bool :=
  timely && effective

def meetsDiscoveryDuty
    (foundPerson timelyNoticeToSeekAgencyAid timelyEscortToAgency : Bool) : Bool :=
  !foundPerson || timelyNoticeToSeekAgencyAid || timelyEscortToAgency

theorem timelyEscortSatisfiesDiscoveryDuty (timelyNotice : Bool) :
    meetsDiscoveryDuty true timelyNotice true = true := by
  cases timelyNotice <;> rfl

example : meetsCivilAffairsDuty true true = true := rfl
example : meetsCivilAffairsDuty true false = false := rfl
example : meetsDiscoveryDuty true true false = true := rfl
example : meetsDiscoveryDuty true false false = false := rfl
example : meetsDiscoveryDuty false false false = true := rfl

/- 原文
第三十二条　违反本条例第十八条规定，在公共区域或者公共设施上涂写、刻画、张贴小广告，燃放烟花爆竹，向江河、湖泊、水库等自然水体和景观水体丢弃废弃物或者实施污染水体的其他行为，在禁止区域焚烧垃圾以及其他产生有毒有害烟尘和恶臭气体的物质，非法食用、买卖野生动物及其制品的，依照《城市市容和环境卫生管理条例》《烟花爆竹安全管理条例》《中华人民共和国水污染防治法》《中华人民共和国大气污染防治法》《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》等法律、法规的规定处理。
-/

/- 违反第十八条的市容与环境行为之转致处理。就公共区域或者公共设施上的涂写、刻画、张贴小广告，向自然或景观水体弃置废弃物或者实施其他污染行为，以及在禁止区域焚烧垃圾等产生有毒有害烟尘和恶臭气体的物质，建模本条对有关法律法规的转致处理。 -/
def refersPublicDefacementToApplicableLaw
    (violatesArticleEighteen inPublicArea onPublicFacility
      writesOnSurface carvesOnSurface postsSmallAdvertisement : Bool) : Bool :=
  violatesArticleEighteen && (inPublicArea || onPublicFacility) &&
    (writesOnSurface || carvesOnSurface || postsSmallAdvertisement)

theorem postingOnPublicFacilityRefersToApplicableLaw
    (inPublicArea writesOnSurface carvesOnSurface : Bool) :
    refersPublicDefacementToApplicableLaw true inPublicArea true
      writesOnSurface carvesOnSurface true = true := by
  simp [refersPublicDefacementToApplicableLaw]

example : refersPublicDefacementToApplicableLaw true true false true false false = true := rfl
example : refersPublicDefacementToApplicableLaw true false false false false true = false := rfl
example : refersPublicDefacementToApplicableLaw false true false false true false = false := rfl

def refersWaterPollutionToApplicableLaw
    (violatesArticleEighteen inNaturalWater inLandscapeWater
      discardsWaste otherwisePollutesWater : Bool) : Bool :=
  violatesArticleEighteen && (inNaturalWater || inLandscapeWater) &&
    (discardsWaste || otherwisePollutesWater)

def refersProhibitedBurningToApplicableLaw
    (violatesArticleEighteen inProhibitedArea
      burnsGarbage burnsOtherCoveredMaterial : Bool) : Bool :=
  violatesArticleEighteen && inProhibitedArea &&
    (burnsGarbage || burnsOtherCoveredMaterial)

theorem wasteInNaturalWaterRefersToApplicableLaw (otherPollution : Bool) :
    refersWaterPollutionToApplicableLaw true true false true otherPollution = true := rfl

example : refersWaterPollutionToApplicableLaw true false true false true = true := rfl
example : refersWaterPollutionToApplicableLaw true false false true false = false := rfl
example : refersProhibitedBurningToApplicableLaw true true true false = true := rfl
example : refersProhibitedBurningToApplicableLaw true false true false = false := rfl

end LocalLaw.«西藏自治区».«山南市».«山南市文明行为促进条例»
