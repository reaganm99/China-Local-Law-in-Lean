import Std

/- 《常州市科技创新促进条例》
常州市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
-/

namespace LocalLaw.«江苏省».«常州市».«常州市科技创新促进条例»

/- 原文
第十七条　本市建立健全支持采购新技术、新工艺、新材料、新产品、新服务的相关制度，促进科技成果转化。
市、县级市（区）人民政府应当加大科技成果转化应用场景建设和开放力度，通过政府首购、订购或者政府购买服务等方式，支持首台（套）重大技术装备、首批次新材料、首版次软件的推广应用，促进科技创新产品的规模化应用。
-/

/- 科技成果转化中首台套装备、首批次材料、首版次软件的推广。市、县级市（区）人民政府可通过政府首购、订购、购买服务等方式支持条款列举的三类创新成果推广。模型限于列举项目及渠道。 -/
inductive ListedProcurementChannel where
  | firstPurchase | subscriptionOrder | purchaseOfServices

def listedProcurementSupport
    (firstMajorEquipment firstBatchMaterial firstVersionSoftware : Bool) :
    Option ListedProcurementChannel → Bool
  | some _ => firstMajorEquipment || firstBatchMaterial || firstVersionSoftware
  | none => false

theorem firstVersionSoftwareSupportedThroughListedChannels (channel : ListedProcurementChannel) :
    listedProcurementSupport false false true (some channel) = true := rfl

example : listedProcurementSupport false true false (some .firstPurchase) = true := rfl
example : listedProcurementSupport false false false (some .purchaseOfServices) = false := rfl
example : listedProcurementSupport true false false none = false := rfl

/- 原文
第七十二条　市、县级市（区）人民政府应当按照国家和省有关规定，对在科技创新活动中取得重大成果或者做出突出贡献的单位和个人给予表彰、奖励。
鼓励社会力量依法依规设立科技奖项，对科技创新活动予以奖励。
-/

/- 政府对科技创新活动重大成果或突出贡献的表彰奖励。在科技创新活动中取得重大成果或者作出突出贡献的单位和个人，适用市、县级市（区）人民政府按国家和省有关规定给予表彰奖励的规定。 -/
def qualifiesForPublicInnovationRecognition
    (inInnovationActivity majorAchievement outstandingContribution : Bool) : Bool :=
  inInnovationActivity && (majorAchievement || outstandingContribution)

theorem outstandingContributionIndependentlyQualifies (majorAchievement : Bool) :
    qualifiesForPublicInnovationRecognition true majorAchievement true = true := by
  cases majorAchievement <;> rfl

example : qualifiesForPublicInnovationRecognition true false true = true := rfl
example : qualifiesForPublicInnovationRecognition true true false = true := rfl
example : qualifiesForPublicInnovationRecognition true false false = false := rfl
example : qualifiesForPublicInnovationRecognition false true true = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市科技创新促进条例»
