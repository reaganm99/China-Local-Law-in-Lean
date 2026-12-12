import Std

/- 《河北省劳动和社会保障监察条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287697f93483
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
-/

namespace LocalLaw.«河北省».«本级».«河北省劳动和社会保障监察条例»

/- 原文
第七条　县级以上人民政府劳动和社会保障行政部门设立的监察机构，应当配备与其任务相适应的劳动和社会保障监察员。监察员由所在地人民政府劳动和社会保障行政部门按规定条件选任，省人民政府劳动和社会保障行政部门统一核发监察证件。
-/

/- 监察员配置和选任发证。县级以上部门所设机构按任务配置监察员，所在地行政部门按规定条件选任，省级行政部门统一核发证件 -/
structure InspectorAdministration where
  staffToMatchTasks : Bool
  mayAppoint : Bool
  issuesCredentials : Bool
  deriving DecidableEq

def inspectorAdministration (isCoveredInspectionBody isLocalDepartment
    meetsAppointmentConditions isProvincialDepartment : Bool) : InspectorAdministration :=
  ⟨isCoveredInspectionBody, isLocalDepartment && meetsAppointmentConditions,
    isProvincialDepartment⟩

theorem staffingAppointmentAndCredentials (covered localDepartment qualified provincial : Bool) :
    (inspectorAdministration covered localDepartment qualified provincial).staffToMatchTasks = covered ∧
    ((inspectorAdministration covered localDepartment qualified provincial).mayAppoint = true ↔
      localDepartment = true ∧ qualified = true) ∧
    (inspectorAdministration covered localDepartment qualified provincial).issuesCredentials = provincial := by
  simp [inspectorAdministration]

example : inspectorAdministration false true true false = ⟨false, true, false⟩ := rfl
example : inspectorAdministration false true false true = ⟨false, false, true⟩ := rfl

/- 原文
第九条　上级劳动和社会保障监察机构必要时经协商可以临时调动下级劳动和社会保障监察机构的监察人员，到需要实施集中监察的区域进行监察。
-/

/- 上级机构临时调动权限。上级机构在必要时经协商可以临时调动下级机构人员到需要集中监察的区域 -/
def mayTemporarilyReassignInspectors (higherToLower necessary consulted
    areaNeedsConcentratedInspection : Bool) : Bool :=
  higherToLower && necessary && consulted && areaNeedsConcentratedInspection

theorem temporaryReassignmentRequiresConditions (higherToLower necessary consulted area : Bool) :
    mayTemporarilyReassignInspectors higherToLower necessary consulted area = true ↔
      higherToLower = true ∧ necessary = true ∧ consulted = true ∧ area = true := by
  simp [mayTemporarilyReassignInspectors, and_assoc]

example : mayTemporarilyReassignInspectors true true true true = true := rfl
example : mayTemporarilyReassignInspectors true true false true = false := rfl

end LocalLaw.«河北省».«本级».«河北省劳动和社会保障监察条例»
