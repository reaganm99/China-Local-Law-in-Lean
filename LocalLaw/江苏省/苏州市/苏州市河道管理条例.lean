import Std

/- 《苏州市河道管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市河道管理条例»

/- 原文
第十九条　编制或者修改其他专业规划应当注重规划区内原有河道的保护和新河道的建设。
合理利用河道岸线资源，岸线利用的具体控制指标应当在相应规划中明确。
-/

/- 其他专业规划编制或修改的两款要求。在编制或修改其他专业规划时，须注重保护原有河道和建设新河道，合理利用岸线资源并明确具体控制指标 -/
def specializedPlanRequirements (protectsExistingChannels attendsNewChannels
    usesBanksReasonably specifiesBankControls : Bool) : Bool :=
  protectsExistingChannels && attendsNewChannels && usesBanksReasonably && specifiesBankControls

theorem specializedPlanRequiresExplicitBankControls
    (protectsExistingChannels attendsNewChannels usesBanksReasonably : Bool) :
    specializedPlanRequirements protectsExistingChannels attendsNewChannels usesBanksReasonably false =
      false := by
  simp [specializedPlanRequirements]

example : specializedPlanRequirements true true true true = true := by decide
example : specializedPlanRequirements true true true false = false := by decide

/- 原文
第二十二条　河道整治应当符合河道保护规划要求，注重河道历史传承和水生态的保护、恢复，改善河道的防洪、灌溉、航运等综合功能，保护河势稳定，维持河道的自然形态，不得任意截弯取直或者改变河道岸线。
-/

/- 河道整治与自然形态维护。整治须符合河道保护规划，注重历史传承和水生态保护恢复，改善综合功能，保护河势稳定并维持自然形态，同时禁止任意截弯取直或改变岸线 -/
def rectificationRequirements (followsProtectionPlan attendsHeritage attendsEcology
    improvesFunctions stabilizesChannel preservesNaturalForm
    arbitraryStraightening arbitraryBankChange : Bool) : Bool :=
  followsProtectionPlan && attendsHeritage && attendsEcology && improvesFunctions &&
    stabilizesChannel && preservesNaturalForm && !(arbitraryStraightening || arbitraryBankChange)

theorem rectificationRejectsArbitraryChannelChanges (arbitraryStraightening arbitraryBankChange : Bool)
    (h : arbitraryStraightening = true ∨ arbitraryBankChange = true) :
    rectificationRequirements true true true true true true arbitraryStraightening
      arbitraryBankChange = false := by
  rcases h with h | h <;> simp [rectificationRequirements, h]

example : rectificationRequirements true true true true true true false false = true := by decide
example : rectificationRequirements true true true true true true true false = false := by decide
example : rectificationRequirements true true true true true true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市河道管理条例»
