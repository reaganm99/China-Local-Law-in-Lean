import Std

/- 《怀化市民族民间医药保护和促进条例》
怀化市人民代表大会常务委员会 · 索引公布日 2023-06-16，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市民族民间医药保护和促进条例»

/- 原文
第四条　市、县（市、区）人民政府应当将民族民间医药事业和产业发展纳入国民经济和社会发展规划，制定保护发展规划，将保护、传承、发展所需工作经费纳入本级财政预算，加强政策支持，加大资金投入。
市、县（市、区）人民政府中医药主管部门负责本行政区域的民族民间医药管理、保护和促进工作。
市、县（市、区）人民政府其他有关主管部门在各自职责范围内负责与民族民间医药管理、保护和促进有关的工作。
-/

/- 第一款的规划和财政保障。市、县级政府应纳入发展规划，制定保护发展规划，将所需工作经费纳入本级财政预算，并加强政策支持和资金投入。 -/
def protectionPlanningDone (inDevelopmentPlan protectionPlan localBudget
    strongerPolicySupport increasedFunding : Bool) : Bool :=
  inDevelopmentPlan && protectionPlan && localBudget && strongerPolicySupport && increasedFunding

theorem protectionPlanningIncludesLocalBudget (a b d e : Bool) :
    protectionPlanningDone a b false d e = false := by
  cases a <;> cases b <;> rfl

example : protectionPlanningDone true true true true true = true := rfl
example : protectionPlanningDone true false true true true = false := rfl

/- 原文
第八条　市、县（市、区）人民政府中医药主管部门应当对民族民间医药文化遗产开展调查、收集、整理工作。文化主管部门应当建立民族民间医药非物质文化遗产保护和传承机制，指导、帮助民族民间医药代表性项目列入非物质文化遗产代表性项目名录，分期分批确定代表性传承项目和传承人，采取认定、记录、建档等措施予以保护和传承。
-/

/- 主管部门的文化遗产行政分工。中医药主管部门承担调查、收集、整理，文化主管部门建立保护和传承机制并指导、帮助代表性项目列入名录。 -/
def heritageActionsDone (investigated collected organized protectionMechanism
    listingAssistance : Bool) : Bool :=
  investigated && collected && organized && protectionMechanism && listingAssistance

theorem heritageActionsRequireInvestigation (b c d e : Bool) :
    heritageActionsDone false b c d e = false := rfl

example : heritageActionsDone true true true true true = true := rfl
example : heritageActionsDone true true true true false = false := rfl

end LocalLaw.«湖南省».«怀化市».«怀化市民族民间医药保护和促进条例»


/- 《怀化市民族民间医药保护和促进条例》
怀化市人民代表大会常务委员会 · 索引公布日 2023-06-16，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市民族民间医药保护和促进条例».Extra1

/- 原文
第一条　根据《中华人民共和国中医药法》《中华人民共和国药品管理法》、国务院《乡村医生从业管理条例》《湖南省实施<中华人民共和国中医药法>办法》等法律法规，结合本市实际，制定本条例。
-/

/- 制定依据。列明四部上位规范作为制定依据，并结合本市实际 -/
inductive LegalBasis
  | traditionalChineseMedicineLaw | drugAdministrationLaw
  | ruralDoctorsRegulations | hunanImplementationMeasures | other
  deriving DecidableEq

def expresslyCites (basis : LegalBasis) : Prop :=
  basis = .traditionalChineseMedicineLaw ∨ basis = .drugAdministrationLaw ∨
  basis = .ruralDoctorsRegulations ∨ basis = .hunanImplementationMeasures

theorem provincialMeasuresAreExpresslyCited :
    expresslyCites .hunanImplementationMeasures :=
  Or.inr (Or.inr (Or.inr rfl))

example : expresslyCites .drugAdministrationLaw := Or.inr (Or.inl rfl)
example : ¬ expresslyCites .other := by unfold expresslyCites; decide

/- 原文
第十二条　支持医疗机构充分吸收和利用民族民间医药疗效好的单方、偏方、验方、秘方以及炮制、制作技术，根据临床用药需要，依法炮制饮片和配制制剂，在指定医疗机构中使用。医疗机构对其炮制饮片和配制制剂的质量负责，保证用药安全。
在村医疗机构执业的中医医师、具备中药材知识和识别能力的乡村医生，按照国家有关规定可以自种、自采地产民族民间药材并在其执业活动中使用。
-/

/- 第一款质量责任。医疗机构对由其自身炮制的饮片和配制的制剂承担质量责任 -/
inductive ProductType
  | preparedDecoctionPieces | formulatedPreparation | other
  deriving DecidableEq

def qualityResponsibility (isMedicalInstitution madeByInstitution : Bool)
    (product : ProductType) : Prop :=
  isMedicalInstitution = true ∧ madeByInstitution = true ∧
  (product = .preparedDecoctionPieces ∨ product = .formulatedPreparation)

theorem institutionOwnProductsCarryQualityResponsibility (product : ProductType)
    (h : product = .preparedDecoctionPieces ∨ product = .formulatedPreparation) :
    qualityResponsibility true true product := ⟨rfl, rfl, h⟩

example : qualityResponsibility true true .formulatedPreparation :=
  institutionOwnProductsCarryQualityResponsibility _ (Or.inr rfl)
example : ¬ qualityResponsibility true false .preparedDecoctionPieces := by
  unfold qualityResponsibility
  decide

/- 原文
第十九条　鼓励和支持高等院校、科研机构、医疗机构和制药企业加强民族民间医药单方、偏方、验方、秘方等的开发研究及应用，开展民族民间医药治病新方法、新技术攻关，研发民族民间药的新制剂。
引导和支持制药企业利用民族民间药制剂申请药品注册。
-/

/- 受鼓励和支持的主体及注册支持。高等院校、科研机构、医疗机构和制药企业是第一款列明的主体，第二款的药品注册申请支持指向制药企业 -/
inductive Organization
  | higherEducation | research | medical | pharmaceutical | other
  deriving DecidableEq

def expresslyNamedForResearchSupport (org : Organization) : Prop :=
  org = .higherEducation ∨ org = .research ∨
  org = .medical ∨ org = .pharmaceutical

def registrationSupport (org : Organization) (usesFolkMedicinePreparation : Bool) :
    Prop :=
  org = .pharmaceutical ∧ usesFolkMedicinePreparation = true

theorem registrationApplicantIsExpressResearchSupportRecipient
    {org : Organization} {usesFolkMedicinePreparation : Bool}
    (h : registrationSupport org usesFolkMedicinePreparation) :
    expresslyNamedForResearchSupport org :=
  Or.inr (Or.inr (Or.inr h.1))

example : registrationSupport .pharmaceutical true := ⟨rfl, rfl⟩
example : ¬ registrationSupport .medical true := by unfold registrationSupport; decide
example : ¬ registrationSupport .pharmaceutical false := by
  unfold registrationSupport
  decide

end LocalLaw.«湖南省».«怀化市».«怀化市民族民间医药保护和促进条例».Extra1
