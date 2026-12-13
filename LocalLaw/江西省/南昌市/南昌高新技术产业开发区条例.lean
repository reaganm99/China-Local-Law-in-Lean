import Std

/- 《南昌高新技术产业开发区条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281c75355d9d
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
-/

namespace LocalLaw.«江西省».«南昌市».«南昌高新技术产业开发区条例»

/- 原文
第四条　高新区应当逐步建设成为高新技术产业化基地、高新技术企业培育基地、科技成果孵化和辐射基地、高新技术产品出口基地和创新人才培养基地。
-/

/- 高新区逐步建设目标。对照条文明列的五项基地建设目标 -/
structure DevelopmentZoneGoals where
  highTechIndustrialization : Bool
  highTechEnterpriseDevelopment : Bool
  researchIncubationAndDiffusion : Bool
  highTechExports : Bool
  innovativeTalentTraining : Bool

def includesAllDevelopmentZoneGoals (goals : DevelopmentZoneGoals) : Bool :=
  goals.highTechIndustrialization && goals.highTechEnterpriseDevelopment &&
    goals.researchIncubationAndDiffusion && goals.highTechExports &&
    goals.innovativeTalentTraining

theorem incubationAndDiffusionRequired (goals : DevelopmentZoneGoals)
    (h : goals.researchIncubationAndDiffusion = false) :
    includesAllDevelopmentZoneGoals goals = false := by
  simp [includesAllDevelopmentZoneGoals, h]

example : includesAllDevelopmentZoneGoals ⟨true, true, true, true, true⟩ = true := rfl
example : includesAllDevelopmentZoneGoals ⟨true, true, true, false, true⟩ = false := rfl

end LocalLaw.«江西省».«南昌市».«南昌高新技术产业开发区条例»
