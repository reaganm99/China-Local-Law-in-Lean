import Std

/- 《济宁市水环境保护条例》
济宁市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市水环境保护条例»

/- 原文
第十一条　市、县（市、区）生态环境保护委员会应当统筹协调、研究决定水环境保护的下列重大事项：
（一）重点河湖的水环境综合整治；
（二）健全水生态环境保护责任、考核、奖惩等机制；
（三）协调相关部门环境保护职责的调整；
（四）协调区域再生水循环体系建设；
（五）建立生态环境、城乡水务、应急、城市管理、公安等部门联动机制，强化突发水环境事件和重大水污染事故应急查证处置；
（六）其他需要统筹协调各部门研究解决的水环境保护事项。
-/

/- 第一至四项及第六项的委员会重大事项职责。市、县（市、区）生态环境保护委员会统筹协调、研究决定前四项事项及符合第六项条件的其他水环境保护事项。 -/
inductive WaterCommitteeMatter where
  | keyRiverLakeRemediation
  | responsibilityAssessmentAndIncentives
  | departmentalDutyAdjustment
  | regionalReclaimedWaterSystem
  | other (waterEnvironmentProtection needsInterdepartmentalCoordination : Bool)

def inWaterCommitteeRemit : WaterCommitteeMatter → Bool
  | .keyRiverLakeRemediation
  | .responsibilityAssessmentAndIncentives
  | .departmentalDutyAdjustment
  | .regionalReclaimedWaterSystem => true
  | .other waterEnvironmentProtection needsInterdepartmentalCoordination =>
      waterEnvironmentProtection && needsInterdepartmentalCoordination

theorem qualifyingOtherWaterMatterIsCovered :
    inWaterCommitteeRemit (.other true true) = true := by decide

example : inWaterCommitteeRemit .regionalReclaimedWaterSystem = true := by decide
example : inWaterCommitteeRemit (.other true false) = false := by decide
example : inWaterCommitteeRemit (.other false true) = false := by decide

/- 原文
第六十二条　鼓励、支持生态渔业养殖方式，发展不投饵滤食性、草食性鱼类增养殖，构建立体生态养殖系统。不得使用国家禁止使用的饵料、饲料、饲料添加剂、药物或者其他有毒有害物质。
鼓励、支持封闭式池塘养殖园区建设，统一处理渔业养殖尾水；采取进排水改造、生物净化、种植水生蔬菜花卉等措施，推进渔业养殖尾水资源化利用。
-/

/- 第一款禁止使用国家禁用的投入品。渔业养殖中不得使用国家禁止使用的饵料、饲料、饲料添加剂、药物或者其他有毒有害物质。 -/
inductive FisheryInput where
  | bait | feed | feedAdditive | drug | other (toxicOrHarmful : Bool)

def prohibitedFisheryInputUse (input : FisheryInput)
    (usedInAquaculture bannedNationally : Bool) : Bool :=
  let covered := match input with
    | .other toxicOrHarmful => toxicOrHarmful
    | _ => true
  usedInAquaculture && bannedNationally && covered

theorem usingNationallyBannedFeedAdditiveIsProhibited :
    prohibitedFisheryInputUse .feedAdditive true true = true := by decide

example : prohibitedFisheryInputUse (.other true) true true = true := by decide
example : prohibitedFisheryInputUse .feed true false = false := by decide
example : prohibitedFisheryInputUse .bait false true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市水环境保护条例»
