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


/- 《威海市文明行为促进条例》
威海市人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
-/

namespace LocalLaw.«山东省».«威海市».«威海市文明行为促进条例».Extra24

/- 原文
第二十四条　移风易俗，文明办理婚丧事宜，文明祭扫。
-/

/- 婚丧事宜、祭扫及移风易俗。婚丧事宜和祭扫分别适用文明办理及文明祭扫要求，移风易俗同时保留。 -/
def meetsCustomsNorm (reformsCustoms hasWeddingOrFuneral civilWeddingOrFuneral
    hasMemorialVisit civilMemorialVisit : Bool) : Bool :=
  reformsCustoms && (!hasWeddingOrFuneral || civilWeddingOrFuneral) &&
    (!hasMemorialVisit || civilMemorialVisit)

theorem civilMemorialRequired (civilMemorialVisit : Bool) :
    meetsCustomsNorm true true true true civilMemorialVisit = civilMemorialVisit := by rfl

example : meetsCustomsNorm true false false true true = true := by decide
example : meetsCustomsNorm true true false true true = false := by decide

/- 原文
第二十五条　热情真诚对待外来人员，并提供力所能及的帮助。
-/

/- 文明对待外来人员。对外来人员热情真诚，并在力所能及时提供帮助。 -/
def meetsVisitorNorm (outsider warm sincere canHelp helps : Bool) : Bool :=
  !outsider || (warm && sincere && (!canHelp || helps))

theorem availableHelpRequired (helps : Bool) :
    meetsVisitorNorm true true true true helps = helps := by rfl

example : meetsVisitorNorm true true true false false = true := by decide
example : meetsVisitorNorm true true true true false = false := by decide

/- 原文
第三十三条　鼓励、支持和保护公民为需要紧急救助的人员实施紧急救助或者提供必要帮助。
-/

/- 对公民紧急救助和必要帮助的政策性保障。公民为需要紧急救助的人员实施紧急救助或者提供必要帮助，落入鼓励、支持和保护的范围。 -/
def eligibleForRescueEncouragementSupportAndProtection
    (citizen recipientNeedsUrgentRescue providesUrgentRescue providesNecessaryHelp : Bool) : Bool :=
  citizen && recipientNeedsUrgentRescue && (providesUrgentRescue || providesNecessaryHelp)

theorem necessaryHelpQualifies (providesUrgentRescue : Bool) :
    eligibleForRescueEncouragementSupportAndProtection true true providesUrgentRescue true = true := by
  cases providesUrgentRescue <;> rfl

example : eligibleForRescueEncouragementSupportAndProtection true true true false = true := by decide
example : eligibleForRescueEncouragementSupportAndProtection true false true true = false := by decide

/- 原文
第四十六条　公安机关应当依法制止和查处违反社会治安管理、网络安全、扰乱公共秩序的不文明行为和违法行为。
-/

/- 节选建模，公安机关对扰乱公共秩序的不文明行为和违法行为依法制止和查处。按扰乱公共秩序分支建模，公安机关依法制止和查处。 -/
def fulfillsPublicOrderDuties (disruptsPublicOrder uncivil unlawful lawfullyStops
    lawfullyInvestigatesAndHandles : Bool) : Bool :=
  if disruptsPublicOrder && (uncivil || unlawful) then
    lawfullyStops && lawfullyInvestigatesAndHandles
  else true

theorem bothPublicOrderDutiesApply (stops handles : Bool) :
    fulfillsPublicOrderDuties true true false stops handles = (stops && handles) := by rfl

example : fulfillsPublicOrderDuties true false true true true = true := by decide
example : fulfillsPublicOrderDuties true false true true false = false := by decide

end LocalLaw.«山东省».«威海市».«威海市文明行为促进条例».Extra24
