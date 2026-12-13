import Std

/- 《天津市实施《中华人民共和国母婴保健法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2017-07-26，施行日 2017-07-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国母婴保健法》办法»

/- 原文
第二条　母婴保健工作应当以预防为主，面向群体、面向基层，实行以保健为中心、保健与临床相结合、医疗保健服务与自我保健相结合的原则。
-/

/- 工作原则。六项法定工作原则共同适用 -/
def followsHealthPrinciples (prevention population community healthFocus clinicalIntegration selfCareIntegration : Bool) : Bool :=
  prevention && population && community && healthFocus && clinicalIntegration && selfCareIntegration

theorem principlesRequireCommunityFocus (p g h c s : Bool) :
    followsHealthPrinciples p g false h c s = false := by
  simp [followsHealthPrinciples]
example : followsHealthPrinciples true true true true true true = true := by decide
example : followsHealthPrinciples true true true true false true = false := by decide

/- 原文
第十三条　孕产期保健包括为育龄妇女和孕产妇提供孕前保健、孕期保健、分娩期保健、产褥期保健，以及影响妇女孕产期健康的主要疾病预防与干预等服务。
-/

/- 服务范围。以服务阶段和期间主要健康问题服务类别表示孕产期保健范围 -/
inductive MaternalService where
  | preconception | pregnancy | childbirth | postpartum | principalHealthProblems | other
  deriving DecidableEq

def maternalServiceIncluded (service : MaternalService) : Bool :=
  decide (service ≠ .other)

theorem postpartumCareInScope : maternalServiceIncluded .postpartum = true := by decide
example : maternalServiceIncluded .preconception = true := by decide
example : maternalServiceIncluded .other = false := by decide

/- 原文
第二十二条　本市将婴儿保健服务普及到六周岁以下幼儿。
婴幼儿保健包括新生儿保健、六周岁以下幼儿健康管理、缺陷疾病筛查和管理、托儿所和幼儿园卫生保健，以及影响婴幼儿身心健康的常见病、多发病防治。
-/

/- 服务普及年龄。采用已满周岁表示未满六周岁的普及边界 -/
def childServiceAgeEligible (completedYears : Nat) : Bool :=
  decide (completedYears < 6)

inductive ChildHealthService where
  | newbornCare | ageBasedManagement | screeningAndManagement | nurseryAndKindergartenCare
  | commonHealthConditions | other
  deriving DecidableEq

def listedChildHealthService (service : ChildHealthService) (completedYears : Nat) : Bool :=
  match service with
  | .ageBasedManagement => childServiceAgeEligible completedYears
  | .other => false
  | _ => true

theorem ageSixOutsideExtension : childServiceAgeEligible 6 = false := by decide
example : childServiceAgeEligible 5 = true := by decide
example : childServiceAgeEligible 7 = false := by decide

/- 原文
第三十四条　市和区卫生计生行政部门设母婴保健监督员，负责母婴保健工作的监督检查。
-/

/- 监督职责。市和区卫生计生行政部门设置母婴保健监督员并由监督员执行监督检查 -/
inductive HealthDepartment where
  | cityHealth | districtHealth | other
  deriving DecidableEq

def mustAppointHealthInspectionSupervisor (department : HealthDepartment) : Bool :=
  decide (department ≠ .other)

theorem districtHealthSupervisorRequired :
    mustAppointHealthInspectionSupervisor .districtHealth = true := by decide
example : mustAppointHealthInspectionSupervisor .cityHealth = true := by decide
example : mustAppointHealthInspectionSupervisor .other = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国母婴保健法》办法»
