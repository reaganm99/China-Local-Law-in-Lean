import Std

/- 《张家口堡保护利用条例》
张家口市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
-/

namespace LocalLaw.«河北省».«张家口市».«张家口堡保护利用条例»

/- 原文
第二十条　有序开展张家口堡风貌整治导则编制工作，明确历史建筑以及现代建筑的整治措施和指导要求。
张家口堡内现有不符合传统风貌的建筑物、构筑物应当依法有序开展整治、改造等工作。
张家口堡内安装遮光篷、遮雨篷、太阳能、空调、空气源、阳光棚以及地上管线、计量装置等设施和店铺招牌、门面装修、照明灯具以及光色等，应当以相关导则为依据，符合传统审美标准，整体应与张家口堡传统风貌、氛围相协调。
-/

/- 第三款所列设施与店铺外观项目。张家口堡内相关安装及装修须以相关导则为依据，符合传统审美标准，整体与传统风貌和氛围相协调 -/
def meetsArticle20AppearanceRequirements
    (followsGuidelines meetsTraditionalAesthetics fitsTraditionalCharacter : Bool) : Bool :=
  followsGuidelines && meetsTraditionalAesthetics && fitsTraditionalCharacter

theorem listedAppearanceProjectFailsWithMissingRequirement
    (guidelines aesthetics character : Bool)
    (missing : guidelines = false ∨ aesthetics = false ∨ character = false) :
    meetsArticle20AppearanceRequirements guidelines aesthetics character = false := by
  rcases missing with h | h | h
  all_goals simp [meetsArticle20AppearanceRequirements, h]

example : meetsArticle20AppearanceRequirements true true true = true := by decide
example : meetsArticle20AppearanceRequirements true true false = false := by decide

/- 原文
第三十条　张家口堡保护范围内的室外噪音应当严格按照国家环境噪声标准执行，禁止在张家口堡内使用高音设备开展经营活动。
-/

/- 经营活动使用高音设备。在张家口堡内使用高音设备开展经营活动属于本条禁止行为 -/
def prohibitedFortBusinessNoise (insideFort usesLoudEquipment businessActivity : Bool) : Bool :=
  insideFort && usesLoudEquipment && businessActivity

theorem businessUsingLoudEquipmentProhibitedInsideFort (businessActivity : Bool) :
    prohibitedFortBusinessNoise true true businessActivity = businessActivity := by
  simp [prohibitedFortBusinessNoise]

example : prohibitedFortBusinessNoise true true true = true := by decide
example : prohibitedFortBusinessNoise true true false = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口堡保护利用条例»


/- 《张家口堡保护利用条例》
张家口市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
-/

namespace LocalLaw.«河北省».«张家口市».«张家口堡保护利用条例».Extra29

/- 原文
第二十九条　在张家口堡保护范围内禁止进行下列具有消防安全隐患的活动：
（一）升放孔明灯、燃放烟花爆竹；
（二）生产、经营、运输、储存非生活必需的易燃易爆物品；
（三）未按照技术标准和规定敷设电气线路，使用超过电路设计负荷、存在消防安全隐患的电器设备；
（四）其他影响消防安全、违反消防规定的活动。
-/

/- 全文。保护范围内禁止列举的消防隐患活动。 -/
def protectedSiteProhibition29 (insideProtectedSite skyLantern fireworks nonessentialFlammableActivity nonstandardWiring unsafeEquipment otherFireViolation : Bool) : Bool := insideProtectedSite && (skyLantern || fireworks || nonessentialFlammableActivity || nonstandardWiring || unsafeEquipment || otherFireViolation)
theorem protectedSiteProhibition29Positive : protectedSiteProhibition29 true true false false false false false = true := rfl
example : protectedSiteProhibition29 true true false false false false false = true := rfl
example : protectedSiteProhibition29 false true false false false false false = false := rfl

end LocalLaw.«河北省».«张家口市».«张家口堡保护利用条例».Extra29
