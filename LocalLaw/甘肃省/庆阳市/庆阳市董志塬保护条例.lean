import Std

/- 《庆阳市董志塬保护条例》
庆阳市人民代表大会常务委员会 · 索引公布日 2025-08-20，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
-/

namespace LocalLaw.«甘肃省».«庆阳市».«庆阳市董志塬保护条例»

/- 原文
第三条　董志塬保护坚持党的领导，落实重在保护、要在治理的要求，贯彻生态优先、绿色发展，因地制宜、分类施策，统筹规划、协同推进的原则，确保面积不减少、功能不退化、生态有改善、质量有提升。
-/

/- 面积、功能、生态和质量目标。保护要求确保面积不减少、功能不退化、生态有改善、质量有提升。 -/
def meetsProtectionTargets (areaRetained functionRetained ecologyImproved qualityImproved : Bool) :
    Bool :=
  areaRetained && functionRetained && ecologyImproved && qualityImproved

theorem area_loss_fails_protection_targets (functionRetained ecologyImproved qualityImproved : Bool) :
    meetsProtectionTargets false functionRetained ecologyImproved qualityImproved = false := rfl

example : meetsProtectionTargets true true true true = true := rfl
example : meetsProtectionTargets true true true false = false := rfl

/- 原文
第三十五条　任何单位和个人有权对实施董志塬保护规划和相关建设活动进行监督，对违反董志塬保护的行为有权投诉、举报和控告。
-/

/- 监督权及投诉、举报、控告权。任何单位或个人可以监督保护规划实施和相关建设，亦可以就违反保护的行为投诉、举报和控告。 -/
inductive ProtectionAction where
  | overseePlanning | overseeConstruction | complain | report | accuse

def protectionActionAllowed (action : ProtectionAction) (protectionViolation : Bool) : Bool :=
  match action with
  | .overseePlanning | .overseeConstruction => true
  | .complain | .report | .accuse => protectionViolation

theorem construction_open_to_oversight :
    protectionActionAllowed .overseeConstruction false = true := rfl

example : protectionActionAllowed .report true = true := rfl
example : protectionActionAllowed .accuse false = false := rfl

end LocalLaw.«甘肃省».«庆阳市».«庆阳市董志塬保护条例»
