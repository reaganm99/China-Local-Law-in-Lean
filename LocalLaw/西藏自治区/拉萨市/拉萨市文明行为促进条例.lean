import Std

/- 《拉萨市文明行为促进条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2022-01-25，施行日 2022-01-25
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市文明行为促进条例»

/- 原文
第十条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
1.  着装得体整洁，不在公共场所赤膊；
```{=html}
<!-- --
```
2.  等候服务依次排队，主动礼让老、弱、病、残、
孕、幼；
（三）在公共场所和公共交通工具内合理设置电子设备音量；
（四）不在公共场所躺卧、踩踏座椅，不以言语和举止侮辱、挑衅他人；
（五）维护市容整洁，不违规占道经营、摆摊设点；
（六）其他维护公共场所秩序的行为规范。
-/

/- 维护公共场所秩序。标记明确列举的违规行为，保留其他规范的适用空间。 -/
inductive ListedPublicOrderViolationCase where
  | publicShirtlessness
  | queueJumping
  | failureToYieldToListedPerson
  | unreasonableDeviceVolumeInPublicOrTransit
  | lyingInPublic
  | steppingOnSeatInPublic
  | insultingOrProvokingOthers
  | unlawfulRoadsideBusinessOrStall
  | waitingInOrder

def listedPublicOrderViolation : ListedPublicOrderViolationCase → Bool
  | .publicShirtlessness => true
  | .queueJumping => true
  | .failureToYieldToListedPerson => true
  | .unreasonableDeviceVolumeInPublicOrTransit => true
  | .lyingInPublic => true
  | .steppingOnSeatInPublic => true
  | .insultingOrProvokingOthers => true
  | .unlawfulRoadsideBusinessOrStall => true
  | .waitingInOrder => false

theorem listedPublicOrderViolationIncludesPublicShirtlessness : listedPublicOrderViolation .publicShirtlessness = true := rfl

example : listedPublicOrderViolation .unlawfulRoadsideBusinessOrStall = true := rfl
example : listedPublicOrderViolation .waitingInOrder = false := rfl

/- 原文
第十八条　在维护餐饮文明方面，应当遵守下列文明行为规范:
（一）杜绝食品浪费，践行"光盘行动"；
（二）推行分餐制，使用公筷公勺；
（三）不酗酒喧哗；
（四）其他维护餐饮文明的行为规范。
-/

/- 维护餐饮文明。标记明确列举的文明餐饮行为。 -/
inductive ListedDiningPracticeCase where
  | preventFoodWasteAndClearPlate
  | serveSeparatePortionsAndUseCommunalUtensils
  | avoidDrunkenNoise
  | wasteFood

def listedDiningPractice : ListedDiningPracticeCase → Bool
  | .preventFoodWasteAndClearPlate => true
  | .serveSeparatePortionsAndUseCommunalUtensils => true
  | .avoidDrunkenNoise => true
  | .wasteFood => false

theorem listedDiningPracticeIncludesPreventFoodWasteAndClearPlate : listedDiningPractice .preventFoodWasteAndClearPlate = true := rfl

example : listedDiningPractice .avoidDrunkenNoise = true := rfl
example : listedDiningPractice .wasteFood = false := rfl

/- 原文
第十九条　本市倡导下列文明行为：
（一）无偿献血、自愿捐献造血干细胞、人体组织和器官；
（二）具备急救技能的公民，对需要急救的人员实施紧急现场救护；
（三）积极参与扶老救孤、济困赈灾、助学助残、扶贫帮困、医疗救助等公益活动；
（四）践行节约适度、绿色低碳、文明健康的生产生活和消费方式；
（五）文明节俭操办婚丧嫁娶和节庆等事宜；
（六）文明、理性煨桑，不乱挂经幡。
-/

/- 本市文明行为倡导中可独立确认的非医疗事项。对应第三项中的非医疗公益活动和第四至第六项。 -/
inductive ListedNonmedicalCivicPracticeCase where
  | careForElderlyAndOrphans
  | disasterAndHardshipRelief
  | educationalAndDisabilityAssistance
  | povertyAndHardshipAssistance
  | frugalGreenHealthyProductionLivingAndConsumption
  | frugalCivilCeremoniesAndFestivities
  | civilRationalSangOfferingAndOrderlyPrayerFlags
  | wastefulCelebration

def listedNonmedicalCivicPractice : ListedNonmedicalCivicPracticeCase → Bool
  | .careForElderlyAndOrphans => true
  | .disasterAndHardshipRelief => true
  | .educationalAndDisabilityAssistance => true
  | .povertyAndHardshipAssistance => true
  | .frugalGreenHealthyProductionLivingAndConsumption => true
  | .frugalCivilCeremoniesAndFestivities => true
  | .civilRationalSangOfferingAndOrderlyPrayerFlags => true
  | .wastefulCelebration => false

theorem listedNonmedicalCivicPracticeIncludesCareForElderlyAndOrphans : listedNonmedicalCivicPractice .careForElderlyAndOrphans = true := rfl

example : listedNonmedicalCivicPractice .civilRationalSangOfferingAndOrderlyPrayerFlags = true := rfl
example : listedNonmedicalCivicPractice .wastefulCelebration = false := rfl

/- 原文
第二十五条　市精神文明建设指导机构和有关部门应当定期组织开展"道德模范"等文明行为先进人物推选活动，举办各类对文明行为促进有示范作用的典型发布会和人物故事分享会等宣传活动。
-/

/- 市精神文明建设指导机构和有关部门的定期组织事项。区分先进人物推选、示范性的典型发布和人物故事分享。 -/
inductive ListedPeriodicCivicPromotionCase where
  | roleModelSelection
  | exemplaryPracticePresentation
  | roleModelStorySharing
  | unrelatedEvent

def listedPeriodicCivicPromotion : ListedPeriodicCivicPromotionCase → Bool
  | .roleModelSelection => true
  | .exemplaryPracticePresentation => true
  | .roleModelStorySharing => true
  | .unrelatedEvent => false

theorem listedPeriodicCivicPromotionIncludesRoleModelSelection : listedPeriodicCivicPromotion .roleModelSelection = true := rfl

example : listedPeriodicCivicPromotion .roleModelStorySharing = true := rfl
example : listedPeriodicCivicPromotion .unrelatedEvent = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市文明行为促进条例»
