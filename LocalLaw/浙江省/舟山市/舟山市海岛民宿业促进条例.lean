import Std

/- 《舟山市海岛民宿业促进条例》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市海岛民宿业促进条例»

/- 原文
第二条　本条例所称海岛民宿，是指利用乡村民居、农村集体用房或者其他配套用房，为游客提供体验当地海岛自然景观、海洋文化、渔家风情和生产生活方式的小型住宿接待场所。
海岛民宿设立范围、条件和建设、运营标准，执行国家、省有关民宿的规定。
-/

/- 第一款的场所定义。小型住宿接待场所须利用乡村民居、农村集体用房或者其他配套用房，并向游客提供条文所述的当地海岛体验。 -/
def isIslandHomestay
    (ruralResidence ruralCollectivePremises otherSupportingPremises
      smallLodging offersLocalIslandExperienceToTourists : Bool) : Bool :=
  (ruralResidence || ruralCollectivePremises || otherSupportingPremises) &&
    smallLodging && offersLocalIslandExperienceToTourists

theorem isIslandHomestay_of_noQualifyingPremises
    (smallLodging offersExperience : Bool) :
    isIslandHomestay false false false smallLodging offersExperience = false := rfl

example : isIslandHomestay false true false true true = true := rfl
example : isIslandHomestay false false true true false = false := rfl

/- 原文
第七条　市、县（区）人民政府应当加强海岛风貌保护与海洋文化传承，明确海岛民宿的产业定位、空间布局、区域特色、基础设施配套等重点内容，并重点促进下列海岛民宿发展：
（一）有利于解决海岛风景名胜区住宿接待能力不足问题的；
（二）有利于村庄风貌整体改造提升、带动农村集体经济发展和村民收入提高、促进海岛共同富裕的；
（三）有利于边远有居民海岛旅游项目开发建设，深入体验海岛自然景观、海洋文化、渔家风情和生产生活方式的；
（四）有利于融合当地海洋产业、海洋文化发展、促进农民就业的。
-/

/- 第四项所列的重点促进情形。有利于融合当地海洋产业和海洋文化发展并有利于促进农民就业的海岛民宿，符合第四项所列情形。 -/
def fourthPriorityGround
    (isHomestay supportsLocalMarineIndustryAndCultureIntegration
      supportsFarmersEmployment : Bool) : Bool :=
  isHomestay && supportsLocalMarineIndustryAndCultureIntegration &&
    supportsFarmersEmployment

theorem fourthPriorityGround_of_integration (supportsEmployment : Bool) :
    fourthPriorityGround true true supportsEmployment = supportsEmployment := rfl

example : fourthPriorityGround true true true = true := rfl
example : fourthPriorityGround true false true = false := rfl
example : fourthPriorityGround true true false = false := rfl

end LocalLaw.«浙江省».«舟山市».«舟山市海岛民宿业促进条例»
