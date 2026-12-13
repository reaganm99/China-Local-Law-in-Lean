import Std

/- 《淮南市爱国卫生条例》
淮南市人民代表大会常务委员会 · 索引公布日 2022-11-29，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市爱国卫生条例»

/- 原文
第一条　为了加强爱国卫生工作，提高人民健康水平，推进健康淮南建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强爱国卫生工作与推进健康淮南建设是明示目标。 -/
def healthLawPurpose (patrioticHealthWork healthyHuainan : Bool) : Bool :=
  patrioticHealthWork || healthyHuainan

theorem healthLawPurposeRule : healthLawPurpose true false = true := rfl

example : healthLawPurpose false true = true := by decide
example : healthLawPurpose false false = false := by decide

/- 原文
第三条　爱国卫生工作坚持以人民健康为中心，政府主导，部门协作，社会动员，预防为主，群防群控，依法治理，实现全民共建共治共享。
-/

/- 治理原则。政府主导、部门协作、社会动员均为明示原则。 -/
def enumeratedGovernancePrinciple (governmentLeadership departmentCooperation socialMobilization : Bool) : Bool :=
  governmentLeadership || departmentCooperation || socialMobilization

theorem enumeratedGovernancePrincipleRule : enumeratedGovernancePrinciple false false true = true := rfl

example : enumeratedGovernancePrinciple false true false = true := by decide
example : enumeratedGovernancePrinciple false false false = false := by decide

/- 原文
第十四条　机关、社会团体、企业事业单位和其他组织应当对工作人员进行健康教育，鼓励组织健康检查，预防职业伤害、职业病以及其他相关疾病。
-/

/- 工作人员健康教育。所列组织应对工作人员开展健康教育。 -/
def staffEducationDuty (coveredOrganization staffMember : Bool) : Bool :=
  coveredOrganization && staffMember

theorem staffEducationDutyRule : ∀ b, staffEducationDuty false b = false := by intro b; rfl

example : staffEducationDuty true true = true := by decide
example : staffEducationDuty true false = false := by decide

/- 原文
第二十五条　医疗卫生机构应当按照规定首诊询问吸烟史，为吸烟者提供戒烟咨询和指导；有条件的医疗机构应当设置戒烟门诊。
-/

/- 机构设置职责。具备条件的医疗机构应设置戒烟门诊。 -/
def cessationClinicSetup (medicalInstitution hasCapacity : Bool) : Bool :=
  medicalInstitution && hasCapacity

theorem cessationClinicSetupRule : ∀ b, cessationClinicSetup false b = false := by intro b; rfl

example : cessationClinicSetup true true = true := by decide
example : cessationClinicSetup true false = false := by decide

/- 原文
第二十七条　爱卫会对违反本条例规定的单位，应当督促其改正；拒不改正的，予以通报批评，并向有关部门建议对其直接责任人给予处分。
-/

/- 拒不改正处理。违反条例的单位拒不改正时，爱卫会通报批评并向有关部门提出处分建议。 -/
def committeeEscalation (unitViolation refusedCorrection : Bool) : Bool :=
  unitViolation && refusedCorrection

theorem committeeEscalationRule : ∀ b, committeeEscalation false b = false := by intro b; rfl

example : committeeEscalation true true = true := by decide
example : committeeEscalation true false = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市爱国卫生条例»
