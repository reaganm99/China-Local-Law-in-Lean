import Std

/- 《黄石市工业遗产保护条例》
黄石市人民代表大会常务委员会 · 索引公布日 2016-09-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市工业遗产保护条例»

/- 原文
第九条　市人民政府设立工业遗产保护专家委员会（以下简称专家委员会）。专家委员会由文物、工业、历史、文化、科技、规划、建筑、旅游和法律等方面的专业人士组成，为市、县（市、区）人民政府普查和认定工业遗产等有关事项提供咨询意见。
-/

/- 专家委员会咨询事项。模型把政府工业遗产普查、认定列为明确载明的咨询事项。 -/
inductive AdvisingGovernment where
  | municipal | countyOrDistrict | township

def listedConsultation (government : AdvisingGovernment) (survey recognition : Bool) : Bool :=
  match government with
  | .municipal | .countyOrDistrict => survey || recognition
  | .township => false

theorem county_recognition_is_advised :
    listedConsultation .countyOrDistrict false true = true := rfl

example : listedConsultation .municipal true false = true := rfl
example : listedConsultation .township true true = false := rfl

/- 原文
第十条　市文物行政主管部门负责制订工业遗产普查和认定的具体办法，并组织实施。
-/

/- 普查及认定办法的制定和实施。市文物行政主管部门的职责同时包括制定具体办法和组织实施。 -/
inductive MeasureTask where
  | formulate | organizeImplementation
  deriving DecidableEq

def measureTasks (isMunicipalRelicsAuthority : Bool) : List MeasureTask :=
  if isMunicipalRelicsAuthority then [.formulate, .organizeImplementation] else []

theorem city_authority_organizes_implementation :
    MeasureTask.organizeImplementation ∈ measureTasks true := by decide

example : MeasureTask.formulate ∈ measureTasks true := by decide
example : MeasureTask.formulate ∉ measureTasks false := by decide

/- 原文
第十三条　工业遗存所有权人、使用人以及其他单位和个人，可以向文物行政主管部门申报或者推荐工业遗产。
-/

/- 申报或推荐的接收机关。所有权人、使用人以及其他单位和个人可向文物行政主管部门申报或推荐。 -/
inductive HeritageApplicant where
  | owner | user | otherOrganization | otherPerson
  deriving DecidableEq

def submissionEligible (applicant : Option HeritageApplicant) (toRelicsAuthority : Bool) :
    Bool :=
  applicant.isSome && toRelicsAuthority

theorem other_person_may_recommend :
    submissionEligible (some .otherPerson) true = true := rfl

example : submissionEligible (some .owner) true = true := rfl
example : submissionEligible (some .user) false = false := rfl

/- 原文
第二十一条　工业遗产保护单位保护范围内不得实施与保护工作无关的建设工程或者爆破、钻探、挖掘等作业，不得葬坟、修墓或者立碑。
因特殊情况需要进行建设工程或者爆破、钻探、挖掘等作业的，应当保证工业遗产保护单位的安全，并经核定公布该工业遗产保护单位的人民政府批准。其中，县（市、区）人民政府公布的工业遗产保护单位，在批准前应当征得市文物行政主管部门同意。
-/

/- 保护范围内特殊建设工程的批准程序。模型仅覆盖特殊情况建设工程，检查安全保障、核定公布机关批准，以及县级公布时事先取得市文物主管部门同意。 -/
def specialConstructionRequirements
    (special safety publisherApproved countyPublished priorMunicipalConsent : Bool) : Bool :=
  special && safety && publisherApproved && (!countyPublished || priorMunicipalConsent)

theorem county_project_requires_prior_consent (special safety publisherApproved : Bool) :
    specialConstructionRequirements special safety publisherApproved true false = false := by
  simp [specialConstructionRequirements]

example : specialConstructionRequirements true true true true true = true := rfl
example : specialConstructionRequirements true true true true false = false := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市工业遗产保护条例»
