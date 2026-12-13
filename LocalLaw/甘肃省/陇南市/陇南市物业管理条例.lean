import Std

/- 《陇南市物业管理条例》
陇南市人民代表大会常务委员会 · 索引公布日 2026-10-15，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市物业管理条例»

/- 原文
第一条　为了规范本市物业管理活动，维护业主、物业服务人等各方合法权益，保障物业的依法、规范、合理、安全使用，营造文明、和谐、舒适的居住和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律法规，结合实际制定本条例。
-/

/- 立法目的。以各方权益、物业使用和居住工作环境三方面标明立法目的。 -/
def listedPropertyPurpose (protectsRights properUse improvesEnvironment : Bool) : Bool :=
  protectsRights || properUse || improvesEnvironment

theorem listedPropertyPurposeRule (protectsRights properUse improvesEnvironment : Bool) :
    listedPropertyPurpose protectsRights properUse improvesEnvironment = (protectsRights || properUse || improvesEnvironment) := by
  rfl

example : listedPropertyPurpose false false true = true := by decide
example : listedPropertyPurpose false false false = false := by decide

/- 原文
第三条　本市物业管理纳入基层社会治理体系，坚持党建引领、政府指导、业主自治、多方参与、协商共建、数智支撑的工作格局。遵循公开公平、便民高效、诚实守信、权责对等、质价相符的原则。
-/

/- 物业管理工作格局。将物业管理纳入基层社会治理体系，以政府指导与业主自治为工作格局的两个组成部分。 -/
def hasGuidanceAndAutonomy (governmentGuidance ownerAutonomy : Bool) : Bool :=
  governmentGuidance && ownerAutonomy

theorem hasGuidanceAndAutonomyRule (governmentGuidance ownerAutonomy : Bool) :
    hasGuidanceAndAutonomy governmentGuidance ownerAutonomy = (governmentGuidance && ownerAutonomy) := by
  rfl

example : hasGuidanceAndAutonomy true true = true := by decide
example : hasGuidanceAndAutonomy false false = false := by decide

/- 原文
第二十五条　建设单位与物业服务人依法订立的前期物业服务合同约定的服务期限届满前，业主委员会或者业主与新物业服务人订立的物业服务合同生效的，前期物业服务合同终止。
-/

/- 前期物业服务合同终止。在约定服务期限届满前，业委会或者业主与新物业服务人订立的合同已生效的，前期合同终止。 -/
def terminatesInterimContract (beforeExpiry committeeSigned ownersSigned newContractEffective : Bool) : Bool :=
  beforeExpiry && (committeeSigned || ownersSigned) && newContractEffective

theorem terminatesInterimContractRule (beforeExpiry committeeSigned ownersSigned newContractEffective : Bool) :
    terminatesInterimContract beforeExpiry committeeSigned ownersSigned newContractEffective = (beforeExpiry && (committeeSigned || ownersSigned) && newContractEffective) := by
  rfl

example : terminatesInterimContract true false true true = true := by decide
example : terminatesInterimContract false false false false = false := by decide

/- 原文
第四十二条　物业专有部分、共有部分进行维护、更新和改造时，相关业主负有协助的义务。
-/

/- 相关业主协助。对物业专有或共有部分实施维护、更新或改造时，相关业主负协助义务。 -/
def ownerMustAssist (affectedOwner maintenance renewal alteration : Bool) : Bool :=
  affectedOwner && (maintenance || renewal || alteration)

theorem ownerMustAssistRule (affectedOwner maintenance renewal alteration : Bool) :
    ownerMustAssist affectedOwner maintenance renewal alteration = (affectedOwner && (maintenance || renewal || alteration)) := by
  rfl

example : ownerMustAssist true false false true = true := by decide
example : ownerMustAssist false false false false = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市物业管理条例»
