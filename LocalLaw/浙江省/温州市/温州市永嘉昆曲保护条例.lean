import Std

/- 《温州市永嘉昆曲保护条例》
温州市人民代表大会常务委员会 · 索引公布日 2024-06-04，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
-/

namespace LocalLaw.«浙江省».«温州市».«温州市永嘉昆曲保护条例»

/- 原文
第三条　下列具有历史、文学、艺术价值的永嘉昆曲资源，应当依法予以保护：
（一）永嘉昆曲传统表演艺术；
（二）永嘉昆曲代表性剧目、剧本、音乐、声腔、曲谱；
（三）永嘉昆曲脸谱、盔头、服饰、化妆、布景、道具、乐器等艺术样式和制作技艺；
（四）永嘉昆曲相关历史档案、文献资料、音像资料以及文化空间；
（五）其他需要保护的永嘉昆曲相关资源。
-/

/- 应保护资源的识别。永嘉昆曲资源具有历史、文学、艺术价值并属于列举类别或兜底类别时，纳入依法保护范围 -/
structure KunquResource where
  hasSpecifiedValue : Bool
  traditionalPerformance : Bool
  representativeWorksOrMusic : Bool
  artisticFormsOrCrafts : Bool
  recordsOrCulturalSpaces : Bool
  otherKunquResourceNeedingProtection : Bool

def protectedResource (r : KunquResource) : Bool :=
  r.hasSpecifiedValue &&
    (r.traditionalPerformance || r.representativeWorksOrMusic ||
     r.artisticFormsOrCrafts || r.recordsOrCulturalSpaces ||
     r.otherKunquResourceNeedingProtection)

theorem listedValuableResourceProtected (r : KunquResource)
    (value : r.hasSpecifiedValue = true) (archive : r.recordsOrCulturalSpaces = true) :
    protectedResource r = true := by
  simp [protectedResource, value, archive]

example : protectedResource ⟨true, false, false, false, false, true⟩ = true := by decide
example : protectedResource ⟨false, true, false, false, false, false⟩ = false := by decide

/- 原文
第十七条　市、县（市、区）人民政府应当将永嘉昆曲演出纳入基本公共文化服务，可以通过政府购买服务、政府补贴等方式支持永嘉昆曲演出团体面向村居（社区）群众开展惠民演出和相关公益性活动。
-/

/- 村居惠民演出支持。市、县（市、区）政府可以通过购买服务、补贴等方式支持永嘉昆曲演出团体为村居群众开展惠民演出或相关公益活动 -/
inductive SupportMethod where
  | procurement | subsidy | otherPermitted
  deriving DecidableEq

def withinSupportScope (isMunicipalOrCountyGovernment isKunquTroupe
    servesVillageOrCommunity publicBenefitPerformance relatedPublicActivity : Bool)
    (_method : SupportMethod) : Bool :=
  isMunicipalOrCountyGovernment && isKunquTroupe && servesVillageOrCommunity &&
    (publicBenefitPerformance || relatedPublicActivity)

theorem supportBySubsidyWithinScope (performance relatedActivity : Bool)
    (eligible : (performance || relatedActivity) = true) :
    withinSupportScope true true true performance relatedActivity .subsidy = true := by
  simpa only [withinSupportScope, Bool.true_and] using eligible

example : withinSupportScope true true true false true .procurement = true := by decide
example : withinSupportScope true true false true false .subsidy = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市永嘉昆曲保护条例»
