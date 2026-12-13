import Std

/- 《杭州市科学技术进步条例》
杭州市人民代表大会常务委员会 · 索引公布日 2011-12-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市科学技术进步条例»

/- 原文
第四条　市和区、县（市）人民政府科学技术行政部门（以下简称科技行政部门）具体负责科学技术进步工作的统筹协调、指导和监督管理；其他有关部门按照职责分工负责有关的科学技术进步工作。
市和区、县（市）科学技术协会（以下简称科协）协助科技行政部门共同推进本市的科学技术进步工作。
-/

/- 第一款和第二款，科技进步工作的机构职责。市和区、县（市）科技行政部门具体负责统筹协调、指导和监督管理；其他有关部门按职责分工负责有关工作；市和区、县（市）科协协助科技行政部门推进科技进步。 -/
inductive ScienceAuthorityLevel where
  | city
  | districtOrCounty

inductive ScienceProgressInstitution where
  | administrativeDepartment (level : ScienceAuthorityLevel)
  | otherRelevantDepartment
  | scienceAssociation (level : ScienceAuthorityLevel)

inductive ScienceProgressDuty where
  | coordination
  | guidance
  | supervisionAndManagement
  | assignedRelatedWork
  | assistAdministrativeDepartment

/-- Whether this article expressly assigns the role for the given institution and work. -/
def scienceProgressDutyAssigned :
    ScienceProgressInstitution → ScienceProgressDuty → Bool → Prop
  | .administrativeDepartment _, .coordination, _ => True
  | .administrativeDepartment _, .guidance, _ => True
  | .administrativeDepartment _, .supervisionAndManagement, _ => True
  | .otherRelevantDepartment, .assignedRelatedWork, withinDivision =>
      withinDivision = true
  | .scienceAssociation _, .assistAdministrativeDepartment, _ => True
  | _, _, _ => False

theorem article4ScienceProgressRoleAssignments (level : ScienceAuthorityLevel)
    (withinDivision : Bool) :
    scienceProgressDutyAssigned (.administrativeDepartment level) .coordination withinDivision ∧
    scienceProgressDutyAssigned (.administrativeDepartment level) .guidance withinDivision ∧
    scienceProgressDutyAssigned (.administrativeDepartment level) .supervisionAndManagement withinDivision ∧
    (scienceProgressDutyAssigned .otherRelevantDepartment .assignedRelatedWork withinDivision ↔
      withinDivision = true) ∧
    scienceProgressDutyAssigned (.scienceAssociation level) .assistAdministrativeDepartment withinDivision := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned (.administrativeDepartment .city) .coordination false := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned (.administrativeDepartment .districtOrCounty)
    .supervisionAndManagement false := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned .otherRelevantDepartment .assignedRelatedWork true := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned .otherRelevantDepartment .assignedRelatedWork false := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned .otherRelevantDepartment .guidance true := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned (.scienceAssociation .city) .assistAdministrativeDepartment false := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned (.scienceAssociation .districtOrCounty) .coordination true := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned (.administrativeDepartment .city)
    .assistAdministrativeDepartment true := by
  simp [scienceProgressDutyAssigned]

/- 原文
第三十五条　对在县以下基层从事农业科技工作的科学技术人员，按照有关规定享受浮动一级薪级工资的待遇，对其中从事农业技术工作累计三十年以上的，退休后其退休费按照基本工资的百分之百计发。对在农业技术开发与推广中作出显著成绩的科学技术人员，应当根据其工作实绩，在职称评聘等方面给予优先考虑。
-/

/- 首句退休费按基本工资百分之百计发条件。在县以下基层从事农业科技工作的科技人员，累计从事农业技术工作满三十年的，退休后退休费按基本工资百分之百计发。 -/
def qualifiesForFullAgriculturalRetirementPay (isGrassrootsScienceWorker isRetired : Bool)
    (agriculturalTechnologyYears : Nat) : Prop :=
  isGrassrootsScienceWorker = true ∧ isRetired = true ∧ 30 ≤ agriculturalTechnologyYears

theorem agriculturalRetirementFullPayThreshold (agriculturalTechnologyYears : Nat) :
    qualifiesForFullAgriculturalRetirementPay true true agriculturalTechnologyYears ↔
      30 ≤ agriculturalTechnologyYears := by
  simp [qualifiesForFullAgriculturalRetirementPay]

example : qualifiesForFullAgriculturalRetirementPay true true 30 := by
  simp [qualifiesForFullAgriculturalRetirementPay]

example : ¬ qualifiesForFullAgriculturalRetirementPay true true 29 := by
  simp [qualifiesForFullAgriculturalRetirementPay]

example : ¬ qualifiesForFullAgriculturalRetirementPay true false 30 := by
  simp [qualifiesForFullAgriculturalRetirementPay]

end LocalLaw.«浙江省».«杭州市».«杭州市科学技术进步条例»


/- 《杭州市科学技术进步条例》
杭州市人民代表大会常务委员会 · 索引公布日 2011-12-07
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市科学技术进步条例».Extra3

/- 原文
第三条　本市实施科教兴市战略、知识产权战略和人才强市战略，坚持自主创新、重点跨越、支撑发展、引领未来的科学技术工作指导方针，深化科学技术体制改革，提高自主创新能力，优先发展科学技术，打造\"天堂硅谷\"，建设创新型城市。
-/

/- 战略和工作方针节选。市级科技工作实施科教、知识产权和人才战略，坚持自主创新并优先发展科学技术。 -/
def scienceStrategy3 (educationScience intellectualProperty talent indigenousInnovation technologyPriority : Bool) : Bool := educationScience && intellectualProperty && talent && indigenousInnovation && technologyPriority
theorem scienceStrategy3Positive : scienceStrategy3 true true true true true = true := rfl
example : scienceStrategy3 true true true true true = true := rfl
example : scienceStrategy3 true false true true true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市科学技术进步条例».Extra3
