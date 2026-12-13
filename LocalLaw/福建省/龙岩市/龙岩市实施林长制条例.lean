import Std

/- 《龙岩市实施林长制条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市实施林长制条例»

/- 原文
第二十三条　有下列表现之一的单位和个人，按照规定予以表扬奖励：
（一）在国土绿化和生态修复中作出突出贡献的；
（二）在森林防火、林业有害生物防控以及森林资源保护利用工作中成效显著的；
（三）在实施林长制工作中履职尽责、勇于担当、成效突出，经验做法在省级以上部门表彰或者推广的；
（四）在深化林业改革发展中起到引领示范作用，推动林业高质量发展中成绩突出的；
（五）其他应当奖励的情形。
-/

/- 仅第三项表扬奖励事由。履职尽责、勇于担当、成效突出，且经验做法获省级以上部门表彰或推广。 -/
def thirdGround (dutiful responsible effective provincial commended promoted : Bool) : Bool :=
  dutiful && responsible && effective && provincial && (commended || promoted)

theorem qualifies_when_practice_promoted (commended : Bool) :
    thirdGround true true true true commended true = true := by
  cases commended <;> decide

example : thirdGround true true true true false true = true := by decide
example : thirdGround true true true false true true = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市实施林长制条例»


/- 《龙岩市实施林长制条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市实施林长制条例».Extra6

/- 原文
第六条　实施林长制应当推动下列工作：
（一）加强森林资源保护，严守生态红线，依法打击破坏森林资源的违法犯罪行为；
（二）科学推进国土绿化，加强森林生态修复，推广水土流失治理“长汀经验”，强化森林经营，提高森林质量；
（三）深化林业综合改革，巩固提升林改“武平经验”，发展绿色生态富民产业；
（四）加强森林资源监测监管，应用先进适用的科技手段，提高森林防火、防治林业有害生物、防范破坏森林资源行为等森林管护能力；
（五）加强基层基础建设，完善基础配套服务体系，充实基层管护力量，提升基层支撑保障能力；
（六）其他森林资源保护发展重点工作。
-/

/- 第一至三项、第四项的监测监管和科技应用、第五及第六项。实施林长制时应推动所列资源保护、绿化修复与经营、综合改革、监测监管及科技应用、基层建设与其他森林资源保护发展重点工作。 -/
structure Article6Work where
  protectForestResources : Bool
  observeEcologicalRedLines : Bool
  combatForestResourceOffensesAccordingToLaw : Bool
  advanceScientificLandGreening : Bool
  restoreForestEcology : Bool
  promoteChangtingErosionControlExperience : Bool
  strengthenForestManagement : Bool
  improveForestQuality : Bool
  deepenForestryReform : Bool
  consolidateAndImproveWupingReformExperience : Bool
  developGreenIndustriesBenefitingResidents : Bool
  monitorAndSuperviseForestResources : Bool
  useAdvancedSuitableTechnology : Bool
  strengthenLocalFoundations : Bool
  improveBasicSupportServices : Bool
  reinforceLocalForestCareStaffing : Bool
  improveLocalSupportCapacity : Bool
  advanceOtherKeyProtectionAndDevelopmentWork : Bool

def article6CoveredWork (work : Article6Work) : Bool :=
  work.protectForestResources && work.observeEcologicalRedLines &&
  work.combatForestResourceOffensesAccordingToLaw && work.advanceScientificLandGreening &&
  work.restoreForestEcology && work.promoteChangtingErosionControlExperience &&
  work.strengthenForestManagement && work.improveForestQuality && work.deepenForestryReform &&
  work.consolidateAndImproveWupingReformExperience && work.developGreenIndustriesBenefitingResidents &&
  work.monitorAndSuperviseForestResources && work.useAdvancedSuitableTechnology &&
  work.strengthenLocalFoundations && work.improveBasicSupportServices &&
  work.reinforceLocalForestCareStaffing && work.improveLocalSupportCapacity &&
  work.advanceOtherKeyProtectionAndDevelopmentWork

theorem article6_monitoring_required (work : Article6Work)
    (covered : article6CoveredWork work = true) :
    work.monitorAndSuperviseForestResources = true := by
  simp only [article6CoveredWork, Bool.and_eq_true] at covered
  exact covered.1.1.1.1.1.1.2

example : article6CoveredWork
    ⟨true, true, true, true, true, true, true, true, true, true, true, true, true,
     true, true, true, true, true⟩ = true := by decide
example : article6CoveredWork
    ⟨true, true, true, true, true, true, true, true, true, true, true, false, true,
     true, true, true, true, true⟩ = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市实施林长制条例».Extra6
