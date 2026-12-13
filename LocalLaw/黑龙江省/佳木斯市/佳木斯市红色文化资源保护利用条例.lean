import Std

/- 《佳木斯市红色文化资源保护利用条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2023-12-25，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市红色文化资源保护利用条例»

/- 原文
第十六条　不可移动红色文化资源自公布之日起一年内，由所在地县（市、区）人民政府合理划定建设控制地带并向社会公布。
建设控制地带内禁止以下行为：
（一）建设污染不可移动红色文化资源及其环境的设施；
（二）存放易燃、易爆、易腐蚀等危及不可移动红色文化资源安全的物品；
（三）其他可能影响不可移动红色文化资源安全及其环境的活动。
-/

/- 第一款。政府自不可移动资源公布之日起一年内划定建设控制地带并公布 -/
def controlZoneDutyMet (designatedByDeadline publishedByDeadline : Bool) : Bool :=
  designatedByDeadline && publishedByDeadline

theorem designationAloneInsufficient
    (designatedByDeadline : Bool) :
    controlZoneDutyMet designatedByDeadline false = false := by
  simp [controlZoneDutyMet]

example : controlZoneDutyMet true true = true := by decide
example : controlZoneDutyMet false true = false := by decide

/- 原文
第十七条　建设工程选址，应当尽可能避开不可移动红色文化资源，因特殊情况不能避开的，应当尽可能实施原址保护。
因重大公共利益需要无法实施原址保护，必须迁移异地保护或者拆除的，应当依法履行审批程序，所需费用由建设单位列入建设工程预算。
-/

/- 第二款。重大公共利益需要且无法原址保护而必须迁移保护或拆除的，建设单位应列预算并依法报批 -/
def relocationProcedureMet
    (majorPublicInterest originalSiteProtectionImpossible relocationOrRemovalRequired
     approvalProcedureFollowed costsBudgeted : Bool) : Bool :=
  !(majorPublicInterest && originalSiteProtectionImpossible && relocationOrRemovalRequired) ||
    (approvalProcedureFollowed && costsBudgeted)

theorem approvalAloneInsufficient :
    relocationProcedureMet true true true true false = false := rfl

example : relocationProcedureMet true true true true true = true := by decide
example : relocationProcedureMet true true true false true = false := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市红色文化资源保护利用条例»


/- 《佳木斯市红色文化资源保护利用条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2023-12-25，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市红色文化资源保护利用条例».Extra3

/- 原文
第三条　本条例所称的红色文化资源，是指新民主主义革命时期以来，中国共产党团结带领各族人民进行重要历史活动所遗留的，具有重要历史价值、文化价值、纪念意义、教育意义的下列物质资源和精神资源：
（一）重要机构、会议、事件、战斗的旧址或者遗址；
（二）重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、墓地和殉难地；
（三）烈士陵园、纪念堂馆、碑、塔、雕塑、公园、广场等纪念设施或者场所；
（四）重要档案、文献、手稿、实物、口述历史记录、回忆记录、声像资料等可移动资源；
（五）与红色文化相关的具有先进性和代表性的文艺作品、人物事迹、革命精神、光荣传统、东北抗联精神和北大荒精神等红色文化精神资源。
-/

/- 第三条及各项所列类别。资源须源自新民主主义革命时期以来党团结带领各族人民开展的重要历史活动，并具原文列明的价值和意义，且属于所列物质或精神资源类别。 -/
inductive ResourceCategory where
  | historicSite | personOrMartyrSite | memorial | movableMaterial | redCultureSpirit | outside
  deriving DecidableEq

def isRedCultureResource
    (fromRelevantHistoricalActivity hasHistoricalValue hasCulturalValue
      hasCommemorativeSignificance hasEducationalSignificance : Bool)
    (category : ResourceCategory) : Bool :=
  fromRelevantHistoricalActivity && hasHistoricalValue && hasCulturalValue &&
    hasCommemorativeSignificance && hasEducationalSignificance &&
    decide (category ≠ .outside)

theorem memorialNeedsHistoricalOrigin (h c m e : Bool) :
    isRedCultureResource false h c m e .memorial = false := rfl

example : isRedCultureResource true true true true true .movableMaterial = true := by decide
example : isRedCultureResource true true true true true .outside = false := by decide
example : isRedCultureResource true true false true true .memorial = false := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市红色文化资源保护利用条例».Extra3
