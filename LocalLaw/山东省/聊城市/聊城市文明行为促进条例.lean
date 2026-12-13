import Std

/- 《聊城市文明行为促进条例》
聊城市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市文明行为促进条例»

/- 原文
第十三条　文明上网，不以发帖、评论的方式攻击、谩骂他人，不利用网络散布虚假信息、淫秽暴力信息和低俗恶俗信息，不通过网络煽动民族仇恨、宣扬迷信思想、传播违法违规内容，不损害他人合法权益，自觉维护网络安全和网络秩序。
-/

/- 文明上网的行为要求。检查有无通过发帖或评论攻击谩骂、有无散布列举的信息、有无通过网络实施列举传播行为、有无损害他人合法权益，以及是否维护网络安全和秩序。 -/
def civilInternetConduct (noPostAbuse noProhibitedInformationSharing noListedOnlinePropagation respectsLegalRights maintainsOnlineSafetyAndOrder : Bool) : Bool :=
  noPostAbuse && noProhibitedInformationSharing && noListedOnlinePropagation && respectsLegalRights && maintainsOnlineSafetyAndOrder

theorem civilInternetConduct_requires_noPostAbuse (noProhibitedInformationSharing noListedOnlinePropagation respectsLegalRights maintainsOnlineSafetyAndOrder : Bool) :
    civilInternetConduct false noProhibitedInformationSharing noListedOnlinePropagation respectsLegalRights maintainsOnlineSafetyAndOrder = false := by
  rfl

example : civilInternetConduct true true true true true = true := by decide
example : civilInternetConduct false true true true true = false := by decide

/- 原文
第十四条　爱岗敬业，恪尽职守，遵守职业道德，遵守工作制度和操作规范，尊重服务对象，提高服务水平。
-/

/- 职业与服务行为要求。同时检查爱岗敬业、恪尽职守、职业道德、工作制度、操作规范、尊重服务对象及提高服务水平。 -/
def professionalConduct (dedicated dutiful professionalEthics workRules operatingStandards respectsRecipients improvesService : Bool) : Bool :=
  dedicated && dutiful && professionalEthics && workRules && operatingStandards && respectsRecipients && improvesService

theorem professionalConduct_requires_dedication (dutiful professionalEthics workRules operatingStandards respectsRecipients improvesService : Bool) :
    professionalConduct false dutiful professionalEthics workRules operatingStandards respectsRecipients improvesService = false := by
  rfl

example : professionalConduct true true true true true true true = true := by decide
example : professionalConduct false true true true true true true = false := by decide

/- 原文
第十六条　移风易俗，喜事新办，不铺张浪费，不盲目攀比，不恶俗闹婚；丧事简办，厚养薄葬，实施节地生态安葬、绿色环保祭祀。
-/

/- 婚丧习俗。同时检查喜事新办、避免铺张浪费和盲目攀比、避免恶俗闹婚，以及丧事简办、厚养薄葬、节地生态安葬和绿色环保祭祀。 -/
def civilCeremonialConduct (updatedWeddings avoidsExtravagance avoidsBlindComparison avoidsVulgarWeddingDisruption simpleFunerals careInLifeSimpleBurial landSavingEcologicalBurial greenMemorialRites : Bool) : Bool :=
  updatedWeddings && avoidsExtravagance && avoidsBlindComparison && avoidsVulgarWeddingDisruption && simpleFunerals && careInLifeSimpleBurial && landSavingEcologicalBurial && greenMemorialRites

theorem civilCeremonialConduct_requires_updatedWeddings (avoidsExtravagance avoidsBlindComparison avoidsVulgarWeddingDisruption simpleFunerals careInLifeSimpleBurial landSavingEcologicalBurial greenMemorialRites : Bool) :
    civilCeremonialConduct false avoidsExtravagance avoidsBlindComparison avoidsVulgarWeddingDisruption simpleFunerals careInLifeSimpleBurial landSavingEcologicalBurial greenMemorialRites = false := by
  rfl

example : civilCeremonialConduct true true true true true true true true = true := by decide
example : civilCeremonialConduct false true true true true true true true = false := by decide

/- 原文
第二十条　军民应当积极参加“双拥”和军民共建活动，公民应当自觉履行保护军事设施的义务。关怀、尊重军人军属，自觉遵守、执行军人、军属优待规定。
-/

/- 拥军优属与军民共建。检查参加双拥活动、参加军民共建、关怀尊重军人军属及遵守执行优待规定。 -/
def militaryCivilianSupport (mutualSupport jointActivities careAndRespect observesPreferentialTreatment : Bool) : Bool :=
  mutualSupport && jointActivities && careAndRespect && observesPreferentialTreatment

theorem militaryCivilianSupport_requires_mutualSupport (jointActivities careAndRespect observesPreferentialTreatment : Bool) :
    militaryCivilianSupport false jointActivities careAndRespect observesPreferentialTreatment = false := by
  rfl

example : militaryCivilianSupport true true true true = true := by decide
example : militaryCivilianSupport false true true true = false := by decide

/- 原文
第二十四条　鼓励无偿献血和自愿捐献造血干细胞、遗体及器官，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。
-/

/- 捐献者权益。对捐献人的捐献意愿、捐献行为和人格尊严分别检查尊重和保护。 -/
def donorRightsRespected (respectForWishes protectionForWishes respectForConduct protectionForConduct respectForDignity protectionForDignity : Bool) : Bool :=
  respectForWishes && protectionForWishes && respectForConduct && protectionForConduct && respectForDignity && protectionForDignity

theorem donorRightsRespected_requires_respectForWishes (protectionForWishes respectForConduct protectionForConduct respectForDignity protectionForDignity : Bool) :
    donorRightsRespected false protectionForWishes respectForConduct protectionForConduct respectForDignity protectionForDignity = false := by
  rfl

example : donorRightsRespected true true true true true true = true := by decide
example : donorRightsRespected false true true true true true = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市文明行为促进条例»
