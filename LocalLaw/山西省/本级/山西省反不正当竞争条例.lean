import Std

/- 《山西省反不正当竞争条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
-/

namespace LocalLaw.«山西省».«本级».«山西省反不正当竞争条例»

/- 原文
第十一条　监督检查部门对依据职权或者通过投诉、举报、其他部门移送、上级交办等途径发现的不正当竞争行为线索，应当予以登记并在规定时限内核查，决定是否立案。
-/

/- 监督检查部门发现不正当竞争行为线索后的处理。监督检查部门依据职权或者经投诉、举报、其他部门移送、上级交办等途径发现相关线索，应登记并在规定时限内核查，决定是否立案。 -/
structure Article11Response where
  registerLead : Bool
  verifyWithinDeadline : Bool
  decideWhetherToFile : Bool
  deriving DecidableEq

inductive Article11LeadSource where
  | officialAuthority
  | complaint
  | report
  | interdepartmentalTransfer
  | superiorAssignment
  | otherDiscovery
  | undiscovered

def article11Response (supervisoryInspectionDepartment unfairCompetitionLead : Bool)
    (source : Article11LeadSource) : Article11Response :=
  let discovered := match source with
    | .undiscovered => false
    | _ => true
  let applies := supervisoryInspectionDepartment && unfairCompetitionLead && discovered
  ⟨applies, applies, applies⟩

theorem transferred_lead_requires_registration_and_review :
    article11Response true true .interdepartmentalTransfer = ⟨true, true, true⟩ := rfl

example : article11Response true true .complaint = ⟨true, true, true⟩ := rfl
example : article11Response true true .undiscovered = ⟨false, false, false⟩ := rfl
example : article11Response true false .report = ⟨false, false, false⟩ := rfl
example : article11Response false true .superiorAssignment = ⟨false, false, false⟩ := rfl

/- 原文
第十八条　监督检查部门发现国家机关工作人员涉嫌支持、包庇不正当竞争行为的，应当将有关线索通报具有管理权限的部门，由其依法处理。
-/

/- 发现国家机关工作人员涉嫌支持、包庇不正当竞争时的通报。监督检查部门发现国家机关工作人员涉嫌支持或包庇不正当竞争行为，应将有关线索通报具有管理权限的部门。 -/
def article18NotifyCompetentDepartment
    (stateOrganStaff suspectedSupport suspectedShielding : Bool) : Bool :=
  stateOrganStaff && (suspectedSupport || suspectedShielding)

theorem either_kind_of_suspicion_requires_notification :
    article18NotifyCompetentDepartment true true false = true ∧
    article18NotifyCompetentDepartment true false true = true := ⟨rfl, rfl⟩

example : article18NotifyCompetentDepartment true true true = true := rfl
example : article18NotifyCompetentDepartment true false false = false := rfl
example : article18NotifyCompetentDepartment false true true = false := rfl

end LocalLaw.«山西省».«本级».«山西省反不正当竞争条例»
