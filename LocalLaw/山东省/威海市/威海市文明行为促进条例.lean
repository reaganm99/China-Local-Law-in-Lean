import Std

/- 《威海市文明行为促进条例》
威海市人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
-/

namespace LocalLaw.«山东省».«威海市».«威海市文明行为促进条例»

/- 原文
第十六条　公民应当文明上网，不编造、散布虚假信息，不以发帖、跟帖评论等方式侮辱或者诽谤他人，不播发、转发道路交通事故、火灾等灾害现场血腥画面或者伤害公民情感的照片、视频，不得允许未成年人进入互联网上网服务营业场所。
-/

/- 未成年人进入互联网上网服务营业场所的禁止规定。以已认定的未成年人身份、场所类别与允许进入三个事实检查此项禁止规定。 -/
def minorAdmissionViolation (isMinor isInternetServiceBusiness allowsEntry : Bool) : Bool :=
  isMinor && isInternetServiceBusiness && allowsEntry

theorem minorAdmissionViolationDependsOnVenue (isInternetServiceBusiness : Bool) :
    minorAdmissionViolation true isInternetServiceBusiness true = isInternetServiceBusiness := by
  cases isInternetServiceBusiness <;> decide

example : minorAdmissionViolation true true true = true := by decide
example : minorAdmissionViolation true true false = false := by decide
example : minorAdmissionViolation false true true = false := by decide

/- 原文
第十八条　公民应当遵守社区文明行为规范，自觉遵守下列规定：
1.  邻里之间和睦相处、团结互助，爱护和合理使用公共空间、设施设备，参与楼院、社区的公益活动；
2.  不违法搭建建筑物、构筑物，不乱停乱放车辆或者堵塞消防通道；
（三）装修房屋不干扰他人正常生活，不野蛮装修影响建筑安全；
（四）不侵占公共绿地、草坪等种植蔬菜、水果等农作物，不占用公共空间堆放物品和饲养家禽、家畜等动物；
（五）其他社区物业管理规定和文明行为规范。
-/

/- 第二项和第三项所列社区行为禁令。区分违法搭建、乱停乱放车辆、堵塞消防通道、装修干扰他人正常生活及野蛮装修影响建筑安全。 -/
def communityConductViolation
    (illegalConstruction improperParking blockedFireLane renovationDisruptsLife
      recklessRenovation endangersBuildingSafety : Bool) : Bool :=
  illegalConstruction || improperParking || blockedFireLane || renovationDisruptsLife ||
    (recklessRenovation && endangersBuildingSafety)

theorem blockedFireLaneViolatesCommunityRule
    (illegalConstruction improperParking renovationDisruptsLife
      recklessRenovation endangersBuildingSafety : Bool) :
    communityConductViolation illegalConstruction improperParking true renovationDisruptsLife
      recklessRenovation endangersBuildingSafety = true := by
  simp [communityConductViolation]

example : communityConductViolation false false false false true true = true := by decide
example : communityConductViolation false false false false true false = false := by decide
example : communityConductViolation false true false false false false = true := by decide

end LocalLaw.«山东省».«威海市».«威海市文明行为促进条例»
