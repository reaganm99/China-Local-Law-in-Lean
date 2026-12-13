import Std

/- 《贵阳市大数据安全管理条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市大数据安全管理条例»

/- 原文
第三条　实施大数据安全管理，应当坚持正确的网络安全观，遵循统一领导、政府管理、行业自律、社会监督、风险防控、权责统一、包容审慎、支持创新的原则。
-/

/- 管理原则。以各项原则同时得到遵循为模型。 -/
def bigDataGovernancePrinciples (correctSecurityView unifiedLeadership governmentManagement industrySelfDiscipline publicOversight riskControl alignedResponsibility inclusivePrudence supportsInnovation : Bool) : Bool :=
  correctSecurityView && unifiedLeadership && governmentManagement && industrySelfDiscipline && publicOversight && riskControl && alignedResponsibility && inclusivePrudence && supportsInnovation
theorem missingResponsibilityAlignmentFails (view leadership government industry publicOversight risk prudence innovation : Bool) :
    bigDataGovernancePrinciples view leadership government industry publicOversight risk false prudence innovation = false := by
  simp [bigDataGovernancePrinciples]
example : bigDataGovernancePrinciples true true true true true true true true true = true := by decide
example : bigDataGovernancePrinciples true true true true false true true true true = false := by decide

/- 原文
第七条　县级以上人民政府以及网信、公安、大数据等主管部门和安全责任单位、大众传播媒介按照各自职责，做好大数据安全宣传教育工作。
-/

/- 宣传教育职责。县级以上政府、有关主管部门、安全责任单位和大众传播媒介按各自职责做好宣传教育。 -/
inductive EducationActor where
  | government | competentDepartment | responsibleEntity | massMedia | other
def owesPublicEducation (actor : EducationActor) (withinRemit : Bool) : Bool :=
  match actor with
  | .other => false
  | _ => withinRemit
theorem mediaEducatesWithinRemit : owesPublicEducation .massMedia true = true := by decide
example : owesPublicEducation .competentDepartment true = true := by decide
example : owesPublicEducation .government false = false := by decide

/- 原文
第十九条　市人民政府建立大数据安全靶场和产品检验场地，对大数据安全新技术、新应用、新产品进行测试、检验，定期开展攻防演练，促进大数据安全城市建设。
-/

/- 市级行政责任归属。仅记录本条列举工作的责任机关。 -/
inductive Article19Actor where
  | cityGovernment | countyGovernment | other
def article19ResponsibleAuthority : Article19Actor → Bool
  | .cityGovernment => true
  | _ => false
theorem countyGovernmentNotNamed : article19ResponsibleAuthority .countyGovernment = false := by decide
example : article19ResponsibleAuthority .cityGovernment = true := by decide
example : article19ResponsibleAuthority .other = false := by decide

/- 原文
第三十五条　违反本条例规定的其他行为，依据《中华人民共和国网络安全法》等法律、法规的相关规定处理。
-/

/- 其他违法行为的处理依据。其他违反条例的行为转由有关法律、法规规定处理。 -/
def referOtherViolationToApplicableLaw (violatesRegulation otherViolation : Bool) : Bool :=
  violatesRegulation && otherViolation
theorem nonViolationDoesNotTriggerReferral (other : Bool) :
    referOtherViolationToApplicableLaw false other = false := by rfl
example : referOtherViolationToApplicableLaw true true = true := by decide
example : referOtherViolationToApplicableLaw true false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市大数据安全管理条例»
