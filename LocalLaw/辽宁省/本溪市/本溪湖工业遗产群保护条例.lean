import Std

/- 《本溪湖工业遗产群保护条例》
本溪市人民代表大会常务委员会 · 索引公布日 2021-04-12，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪湖工业遗产群保护条例»

/- 原文
第二十三条　本溪湖工业遗产群展示工程应当按照相关程序报批，用于展示服务的工程和绿化设计，除应当符合本溪湖工业遗产保护利用规划外，还应当与本溪湖工业遗产群文物本体、风格、内涵及其环境相协调，不得影响本溪湖工业遗产群文物原状和历史环境。
-/

/- 展示服务工程和绿化设计。展示工程依程序报批；展示服务工程和绿化设计须符合规划、与遗产及环境相协调，并保持文物原状和历史环境。 -/
def displayRequirements (submitted plan coordinated original historicEnvironment : Bool) : Prop :=
  submitted = true ∧ plan = true ∧ coordinated = true ∧ original = true ∧ historicEnvironment = true
theorem displayDesignPreservesHeritage (original historicEnvironment : Bool) :
    displayRequirements true true true original historicEnvironment ↔
      original = true ∧ historicEnvironment = true := by
  simp [displayRequirements]
example : displayRequirements true true true true true := by simp [displayRequirements]
example : ¬ displayRequirements true true true true false := by simp [displayRequirements]

/- 原文
第二十八条　违反本条例第十五条规定，擅自修缮、改造工业遗产建筑的，由本溪湖工业遗产群保护管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施;逾期不恢复原状或者不采取其他补救措施的，本溪湖工业遗产群保护管理机构可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
-/

/- 擅自修缮改造后的代为补救。擅自修缮、改造者在补救期限届满后仍未恢复原状或采取其他补救措施的，管理机构可以指定有能力的单位代为处理。 -/
def mayAppointRemedy (unauthorized deadlineElapsed restored otherwiseRemedied capable : Bool) : Prop :=
  unauthorized = true ∧ deadlineElapsed = true ∧ restored = false ∧
    otherwiseRemedied = false ∧ capable = true
theorem substituteRemedyAfterDeadline (deadlineElapsed capable : Bool) :
    mayAppointRemedy true deadlineElapsed false false capable ↔
      deadlineElapsed = true ∧ capable = true := by
  simp [mayAppointRemedy]
example : mayAppointRemedy true true false false true := by simp [mayAppointRemedy]
example : ¬ mayAppointRemedy true false false false true := by simp [mayAppointRemedy]

/- 原文
第三十三条　人民法院、人民检察院、公安机关和市场监督管理等部门对依法没收的可移动工业遗产，应当登记造册，妥善保管，结案后依法移交本溪湖工业遗产群保护利用管理机构。
-/

/- 依法没收的可移动工业遗产。法定机关须登记、妥善保管依法没收的可移动工业遗产，结案后依法移交。 -/
def requiresCustody (competent lawfullyConfiscated movable : Bool) : Prop :=
  competent = true ∧ lawfullyConfiscated = true ∧ movable = true
def requiresTransfer (competent lawfullyConfiscated movable caseClosed : Bool) : Prop :=
  requiresCustody competent lawfullyConfiscated movable ∧ caseClosed = true
theorem confiscatedHeritageTransferAfterClosure (competent lawfullyConfiscated movable : Bool) :
    requiresTransfer competent lawfullyConfiscated movable true ↔
      requiresCustody competent lawfullyConfiscated movable := by
  simp [requiresTransfer]
example : requiresTransfer true true true true := by simp [requiresTransfer, requiresCustody]
example : ¬ requiresTransfer true true true false := by simp [requiresTransfer, requiresCustody]

end LocalLaw.«辽宁省».«本溪市».«本溪湖工业遗产群保护条例»


/- 《本溪湖工业遗产群保护条例》
本溪市人民代表大会常务委员会 · 索引公布日 2021-04-12，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪湖工业遗产群保护条例».Extra5

/- 原文
第五条　市文化旅游部门为本溪湖工业遗产群保护管理机构，承担本溪湖工业遗产群的普查认定、制定实施保护利用规划、组织科学研究和对外宣传等文物保护职能。
-/

/- 全条。市文旅部门承担条文列举的文保职能。 -/
inductive Department where
  | municipalCultureTourism | other
  deriving DecidableEq

inductive ProtectionTask where
  | surveyAndIdentification | protectionUsePlanning | researchOrganization | publicOutreach
  deriving DecidableEq

def assignedProtectionFunction (department : Department) (task : ProtectionTask) : Bool :=
  match department, task with
  | .municipalCultureTourism, .surveyAndIdentification
  | .municipalCultureTourism, .protectionUsePlanning
  | .municipalCultureTourism, .researchOrganization
  | .municipalCultureTourism, .publicOutreach => true
  | .other, _ => false

theorem researchIsProtectionFunction :
    assignedProtectionFunction .municipalCultureTourism .researchOrganization = true := rfl

example : assignedProtectionFunction .municipalCultureTourism .publicOutreach = true := rfl
example : assignedProtectionFunction .other .publicOutreach = false := rfl

/- 原文
第八条　本溪湖工业遗产群所有权人、使用人为本溪湖工业遗产群的保护责任主体，承担日常维护和管理职责，接受和配合本溪湖工业遗产群保护管理机构的协调、指导和监督。
-/

/- 全条。所有权人、使用人均承担日常维护管理并配合保护管理机构。 -/
structure HeritageDuties where
  routineMaintenanceAndManagement : Bool
  acceptAndCooperateWithCoordinationGuidanceSupervision : Bool
  deriving DecidableEq

def heritageDuties (owner user : Bool) : HeritageDuties :=
  if owner || user then ⟨true, true⟩ else ⟨false, false⟩

theorem userHasProtectionDuties (owner : Bool) :
    heritageDuties owner true = ⟨true, true⟩ := by cases owner <;> rfl

example : heritageDuties true false = ⟨true, true⟩ := rfl
example : heritageDuties false false = ⟨false, false⟩ := rfl

end LocalLaw.«辽宁省».«本溪市».«本溪湖工业遗产群保护条例».Extra5
