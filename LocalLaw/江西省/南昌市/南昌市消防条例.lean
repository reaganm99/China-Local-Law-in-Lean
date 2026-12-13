import Std

/- 《南昌市消防条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281b11205c25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市消防条例»

/- 原文
第三条　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络，实施网格化管理。
-/

/- 消防工作的行政组织原则及制度。核对政府统一领导、部门依法监管、单位全面负责、公民参与及责任制、社会化网络和网格化管理 -/
structure FireGovernance where
  unifiedGovernmentLeadership : Bool
  lawfulDepartmentOversight : Bool
  fullInstitutionalResponsibility : Bool
  activePublicParticipation : Bool
  responsibilitySystem : Bool
  socialNetwork : Bool
  gridManagement : Bool

def fireGovernanceOrganized (g : FireGovernance) : Bool :=
  g.unifiedGovernmentLeadership && g.lawfulDepartmentOversight &&
    g.fullInstitutionalResponsibility && g.activePublicParticipation &&
    g.responsibilitySystem && g.socialNetwork && g.gridManagement

theorem lawfulOversightRequired (g : FireGovernance)
    (h : g.lawfulDepartmentOversight = false) :
    fireGovernanceOrganized g = false := by
  simp [fireGovernanceOrganized, h]

example : fireGovernanceOrganized ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : fireGovernanceOrganized ⟨true, true, true, true, true, true, false⟩ = false := rfl

end LocalLaw.«江西省».«南昌市».«南昌市消防条例»
