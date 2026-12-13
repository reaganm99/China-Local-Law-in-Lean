import Std

/- 《内蒙古自治区煤炭管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区煤炭管理条例»

/- 原文
第十四条　煤矿投入生产前应当通过竣工验收。开采煤炭资源应当符合国家相关规程规范，遵守合理的开采顺序，达到规定的煤炭资源回采率。
鼓励采用保水开采、充填开采等绿色开采技术，支持开采边角残煤、极薄煤。
煤炭生产应当依法在批准的开采范围内进行，不得超越批准的开采范围越界、越层开采；不得以灭火工程为名，盗采煤炭资源。
-/

/- 煤矿投入生产及开采要求。核对竣工验收、规程规范、开采顺序、规定回采率以及是否处于批准范围。 -/
def productionChecks
    (accepted followsStandards properOrder meetsRecoveryRate withinApprovedScope : Bool) :
    Prop :=
  accepted = true ∧ followsStandards = true ∧ properOrder = true ∧
    meetsRecoveryRate = true ∧ withinApprovedScope = true

theorem noProductionWithoutAcceptance
    (followsStandards properOrder meetsRecoveryRate withinApprovedScope : Bool) :
    ¬ productionChecks false followsStandards properOrder meetsRecoveryRate withinApprovedScope := by
  intro h
  cases h.1

example : productionChecks true true true true true := by unfold productionChecks; decide
example : ¬ productionChecks true true true true false := by unfold productionChecks; decide

/- 原文
第二十九条　电力、化工、建材等重点用煤企业应当在有利于节约资源、保护生态环境的前提下，按照减量化优先的原则实施清洁低碳改造。
-/

/- 重点用煤企业清洁低碳改造。核对改造有利于节约资源和保护生态环境，并遵循减量化优先原则。 -/
def retrofitChecks (savesResources protectsEnvironment reductionFirst : Bool) : Prop :=
  savesResources = true ∧ protectsEnvironment = true ∧ reductionFirst = true

theorem resourceSavingsAloneInsufficient :
    ¬ retrofitChecks true false true := by
  intro h
  cases h.2.1

example : retrofitChecks true true true := by unfold retrofitChecks; decide
example : ¬ retrofitChecks true true false := by unfold retrofitChecks; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区煤炭管理条例»
