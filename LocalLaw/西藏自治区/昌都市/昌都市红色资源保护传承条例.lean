import Std

/- 《昌都市红色资源保护传承条例》
昌都市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市红色资源保护传承条例»

/- 原文
第三条　本条例所称红色资源，是指中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的，具有历史价值、纪念意义、教育意义的下列物质资源和精神资源：
（一）重要机构、会议、事件、战役、战斗的旧址或者遗址；
（二）重要人物的故居、旧居、活动地或者墓地；
（三）烈士陵园和纪念堂馆、雕塑、广场等纪念设施或者场所；
（四）重要档案、文献、手稿、实物、声像资料；
（五）具有重要影响的口述记忆、回忆录；
（六）其他需要保护传承的物质资源和精神资源。
-/

/- 红色资源的构成。资源在所列历史阶段由党领导各族人民形成并具备法定价值及类型 -/
inductive RedResourceKind where
  | site | significantPersonPlace | memorial | archiveOrArtifact | oralHistoryOrMemoir
  | otherRequiringPreservation | other
  deriving DecidableEq
def qualifiesAsRedResource (statutoryPeriod producedUnderPartyLeadership hasStatutoryValue : Bool)
    (kind : RedResourceKind) : Bool :=
  statutoryPeriod && producedUnderPartyLeadership && hasStatutoryValue && (kind != .other)
theorem statutoryValueRequired (period leadership : Bool) (kind : RedResourceKind) :
    qualifiesAsRedResource period leadership false kind = false := by
  simp [qualifiesAsRedResource]
example : qualifiesAsRedResource true true true .archiveOrArtifact = true := by decide
example : qualifiesAsRedResource true true true .other = false := by decide

/- 原文
第三十一条　国家机关、人民团体、企业事业单位、基层群众性自治组织等，根据实际在“七一”、国庆节、建军节、西藏百万农奴解放纪念日等重要节点，组织开展红色宣传教育活动。
-/

/- 重要节点的宣传教育。所列机关团体和组织结合实际在重要节点开展宣传教育 -/
inductive EducationOccasion where
  | julyFirst | nationalDay | armyDay | emancipationCommemoration | otherImportant | ordinary
  deriving DecidableEq
def redEducationRequired (coveredOrganization appropriate : Bool) (occasion : EducationOccasion) : Bool :=
  coveredOrganization && appropriate && (occasion != .ordinary)
theorem nationalDayEducationCovered : redEducationRequired true true .nationalDay = true := by decide
example : redEducationRequired true true .julyFirst = true := by decide
example : redEducationRequired true true .ordinary = false := by decide

/- 原文
第三十二条　档案馆、博物馆、纪念馆、图书馆等收藏研究单位，结合公众需求开展专题展览、公益讲座、媒体宣传、阅读推广等活动。
具备开放条件的不可移动红色资源按照有关规定，免费或者优惠向公众开放。
-/

/- 不可移动红色资源开放。具备开放条件的不可移动红色资源按有关规定向公众免费或优惠开放 -/
def requiresReducedOrFreeAccess (immovable readyToOpen : Bool) : Bool := immovable && readyToOpen
def meetsPublicAccessPrice (free discounted : Bool) : Bool := free || discounted
theorem eligibleImmovableResourceHasAccessRule :
    requiresReducedOrFreeAccess true true = true := by decide
example : meetsPublicAccessPrice false true = true := by decide
example : meetsPublicAccessPrice false false = false := by decide
example : requiresReducedOrFreeAccess true false = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市红色资源保护传承条例»
