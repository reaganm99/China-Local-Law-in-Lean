import Std

/- 《焦作市文明行为促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2022-08-18，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市文明行为促进条例»

/- 原文
第十三条　经营者应当文明经营，自觉遵守下列行为：
（一）诚信经营，不得欺诈、诱导或者强制消费；
（二）不得违规占用城市公共场所摆摊经营、兜售物品；
（三）不得泄漏或者不正当使用在经营活动中知悉的商业秘密和个人信息；
（四）营运车辆、宾馆、餐饮经营者不得在火车站、汽车站出站口或者景区招揽客人；
（五）法律、法规的其他规定。
-/

/- 特定行业经营者在所列场所招揽客人。营运车辆、宾馆或餐饮经营者不得在火车站或汽车站出站口或者景区招揽客人。 -/
def prohibitedSolicitation (transport hotel restaurant railExit coachExit scenic solicits : Bool) : Bool :=
  (transport || hotel || restaurant) && (railExit || coachExit || scenic) && solicits

theorem restaurantSolicitationAtCoachExitProhibited (transport hotel railExit scenic : Bool) :
    prohibitedSolicitation transport hotel true railExit true scenic true = true := by
  simp [prohibitedSolicitation]

example : prohibitedSolicitation false true false false false true true = true := by decide
example : prohibitedSolicitation false true false false false false true = false := by decide

/- 原文
第二十三条　新闻媒体应当积极宣传文明行为规范，刊播公益广告，报道先进典型，曝光不文明行为，营造全社会自觉践行文明行为的氛围。
公交站亭、公共汽车和建设工地围挡等载体应当按照规定发布公益广告，宣传促进文明行为。
鼓励单位和个人创作、传播有益于文明行为促进的文学艺术、自然科学和社会科学等作品，普及文明行为规范。
-/

/- 列举载体的公益广告发布义务。公交站亭、公共汽车和建设工地围挡应当按照规定发布公益广告。 -/
def carrierRequiresPublicServiceAds (busShelter bus constructionHoarding : Bool) : Bool :=
  busShelter || bus || constructionHoarding

theorem constructionHoardingRequiresPublicServiceAds (busShelter bus : Bool) :
    carrierRequiresPublicServiceAds busShelter bus true = true := by
  simp [carrierRequiresPublicServiceAds]

example : carrierRequiresPublicServiceAds true false false = true := by decide
example : carrierRequiresPublicServiceAds false false false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市文明行为促进条例»
