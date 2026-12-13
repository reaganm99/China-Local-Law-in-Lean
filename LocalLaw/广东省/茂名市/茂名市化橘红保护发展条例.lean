import Std

/- 《茂名市化橘红保护发展条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市化橘红保护发展条例»

/- 原文
第十二条　化州柚种苗生产应当严格执行种苗检验、检疫规程，经检验、检疫不符合标准的，不得作为种苗使用。
禁止假冒化州柚良种繁育基地种苗产品。
-/

/- 种苗使用及禁止假冒。种苗检验和检疫均须达标，并禁止假冒良种繁育基地种苗产品 -/
def meetsSeedlingUseConditions (inspectionPassed quarantinePassed counterfeit : Bool) : Bool :=
  inspectionPassed && quarantinePassed && !counterfeit

theorem failedQuarantineBarsUse (inspectionPassed counterfeit : Bool) :
    meetsSeedlingUseConditions inspectionPassed false counterfeit = false := by
  cases inspectionPassed <;> rfl

example : meetsSeedlingUseConditions true true false = true := by decide
example : meetsSeedlingUseConditions true true true = false := by decide

/- 原文
第十七条　化州柚种植企业、合作社应当根据化州柚的生长特点，科学合理使用以有机肥为主体的肥料，优先采用生物防治方法进行病虫害防治，保证化州柚产品符合质量标准。
-/

/- 企业和合作社的产品质量义务。对种植企业和合作社核对所产化州柚是否符合质量标准 -/
inductive Grower where
  | enterprise | cooperative | other
  deriving DecidableEq

def qualityDutyViolated (grower : Grower) (meetsQualityStandard : Bool) : Bool :=
  (grower == .enterprise || grower == .cooperative) && !meetsQualityStandard

theorem nonconformingProductFailsQualityDuty (grower : Grower)
    (covered : grower = .enterprise ∨ grower = .cooperative) :
    qualityDutyViolated grower false = true := by
  rcases covered with h | h <;> subst grower <;> rfl

example : qualityDutyViolated .enterprise false = true := by decide
example : qualityDutyViolated .cooperative true = false := by decide

/- 原文
第四十二条　市、化州市农业农村主管部门应当根据国家、省公告的产品质量技术要求和化州柚种植技术规程，对化州柚种苗选育、良种繁育、标准种植等进行指导，加强对农药、化肥等投入品使用的监督管理，并组织开展种植技能培训。
-/

/- 农业农村主管部门的指导、监管和培训。市、化州市农业农村主管部门应依据所涉质量技术要求及种植技术规程进行指导，并加强投入品使用监管、组织种植技能培训 -/
def dutiesCompleted (guidanceAccordingToRequirements inputUseSupervised trainingOrganized : Bool) : Bool :=
  guidanceAccordingToRequirements && inputUseSupervised && trainingOrganized

theorem trainingRequired (guidanceAccordingToRequirements inputUseSupervised : Bool) :
    dutiesCompleted guidanceAccordingToRequirements inputUseSupervised false = false := by
  cases guidanceAccordingToRequirements <;> cases inputUseSupervised <;> rfl

example : dutiesCompleted true true true = true := by decide
example : dutiesCompleted true true false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市化橘红保护发展条例»
