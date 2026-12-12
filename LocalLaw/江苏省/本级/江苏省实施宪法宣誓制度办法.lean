import Std

/- 《江苏省实施宪法宣誓制度办法》
江苏省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-07-29
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施宪法宣誓制度办法»

/- 原文
第二条　本省地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 地方国家工作人员就职宣誓。以产生机关、产生方式和就职状态判定公开宣誓义务。 -/
inductive SelectingBody where
  | assembly | standingCommittee | government | supervisionCommission | court | procuratorate | other

inductive SelectionMode where
  | election | appointment

def coveredSelection (body : SelectingBody) (atLeastCounty : Bool) (mode : SelectionMode) : Bool :=
  match body, mode with
  | .assembly, _ => true
  | .standingCommittee, _ => atLeastCounty
  | .government, .appointment | .supervisionCommission, .appointment
  | .court, .appointment | .procuratorate, .appointment => true
  | _, _ => false

def publicOathRequired (body : SelectingBody) (mode : SelectionMode)
    (atLeastCounty stateWorker takingOffice : Bool) : Bool :=
  stateWorker && takingOffice && coveredSelection body atLeastCounty mode

theorem assembly_selection_requires_public_oath (mode : SelectionMode) (atLeastCounty : Bool) :
    publicOathRequired .assembly mode atLeastCounty true true = true := by
  cases mode <;> rfl

example : publicOathRequired .court .appointment false true true = true := by decide
example : publicOathRequired .standingCommittee .appointment false true true = false := by decide
example : publicOathRequired .assembly .election true true false = false := by decide

/- 原文
第六条　县级以上地方各级人民代表大会常务委员会任命的本级人民代表大会常务委员会副秘书长，工作委员会主任、副主任、委员，办事机构主任、副主任，代表资格审查委员会主任委员、副主任委员、委员，决定任命的本级人民政府秘书长和政府组成部门的厅长、局长、主任等，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由本级人民代表大会常务委员会主任会议组织，承担人事任免工作的机构负责具体工作。
-/

/- 县级以上地方人大常委会有关任命人员宣誓。已依法产生的列明任命人员应宣誓，并由本级人大常委会主任会议组织、承担人事任免工作的机构负责具体工作。 -/
inductive ListedAppointment where
  | standingCommitteeAppointment | governmentDecisionAppointment | other

structure OathArrangement where
  mustSwear : Bool
  directorsMeetingOrganizes : Bool
  appointmentsOfficeHandlesDetails : Bool
  deriving DecidableEq

def appointmentOath (appointment : ListedAppointment) (atLeastCounty legallySelected : Bool) :
    OathArrangement :=
  let covered := match appointment with
    | .other => false
    | _ => atLeastCounty && legallySelected
  ⟨covered, covered, covered⟩

theorem appointed_government_officers_oath_organizer :
    (appointmentOath .governmentDecisionAppointment true true).directorsMeetingOrganizes = true := rfl

example : appointmentOath .standingCommitteeAppointment true true = ⟨true, true, true⟩ := by decide
example : appointmentOath .governmentDecisionAppointment true false = ⟨false, false, false⟩ := by decide
example : appointmentOath .other true true = ⟨false, false, false⟩ := by decide

end LocalLaw.«江苏省».«本级».«江苏省实施宪法宣誓制度办法»
