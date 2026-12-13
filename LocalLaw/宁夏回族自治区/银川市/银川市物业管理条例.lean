import Std

/- 《银川市物业管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2024-10-14，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市物业管理条例»

/- 原文
第十一条　建设单位应当在销售物业之前，制定临时管理规约，对有关物业的使用、维护、管理，业主的共同利益、应当履行的义务以及违反管理规约应当承担的责任等事项依法作出约定。
-/

/- 建设单位销售物业前的临时管理规约。规约须在销售之前制定，且依法约定物业使用、维护、管理，业主共同利益、义务及违反规约的责任等事项。 -/
structure Covenant where
  madeBeforeSale : Bool
  coversUse : Bool
  coversMaintenance : Bool
  coversManagement : Bool
  coversCommonInterests : Bool
  coversOwnerDuties : Bool
  coversLiability : Bool

def meetsListedCovenantRequirements (c : Covenant) : Bool :=
  c.madeBeforeSale && c.coversUse && c.coversMaintenance &&
    c.coversManagement && c.coversCommonInterests && c.coversOwnerDuties &&
    c.coversLiability

theorem late_covenant_fails (c : Covenant) (late : c.madeBeforeSale = false) :
    meetsListedCovenantRequirements c = false := by
  simp [meetsListedCovenantRequirements, late]

example : meetsListedCovenantRequirements ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : meetsListedCovenantRequirements ⟨true, true, true, true, true, true, false⟩ = false := rfl

/- 原文
第十四条　业主依法享有的物业共用部位、共用设施设备、共有部分的所有权或者使用权，建设单位不得擅自处分。
建设单位应当在物业买卖合同中对配套设施设备的所有权或者使用权进行约定，未约定的配套设施设备的所有权或者使用权归全体业主所有。
-/

/- 物业共有权益和配套设施设备权利。建设单位不得擅自处分业主依法享有的共有物业权益；配套设施设备的所有权或使用权应在买卖合同中约定，未约定时归全体业主。 -/
def unauthorizedDisposalProhibited (legallySharedRight authorized : Bool) : Bool :=
  legallySharedRight && !authorized

inductive AccessoryRightRule where
  | agreement | allOwners

def accessoryRightRule (agreedInSaleContract : Bool) : AccessoryRightRule :=
  if agreedInSaleContract then .agreement else .allOwners

theorem unagreed_right_belongs_to_all_owners : accessoryRightRule false = .allOwners := rfl

example : accessoryRightRule true = .agreement := rfl
example : unauthorizedDisposalProhibited true false = true := rfl
example : unauthorizedDisposalProhibited true true = false := rfl

/- 原文
第五十条　除有关国家机关依法调取外，未经业主、物业使用人书面同意，建设单位、物业服务企业、业主委员会不得向他人出售或者非法提供业主、物业使用人的个人信息。
-/

/- 业主及物业使用人个人信息的出售或非法提供。对建设单位、物业服务企业和业主委员会，非有关国家机关依法调取且缺少书面同意时，出售或非法提供信息触发本条禁止。 -/
inductive InformationHolder where
  | developer | serviceCompany | ownersCommittee | other

def isCoveredHolder : InformationHolder → Bool
  | .developer | .serviceCompany | .ownersCommittee => true
  | .other => false

def disclosureProhibited (holder : InformationHolder)
    (lawfulAgencyRequest writtenConsent sale unlawfulProvision : Bool) : Bool :=
  isCoveredHolder holder && !lawfulAgencyRequest && !writtenConsent &&
    (sale || unlawfulProvision)

theorem sale_without_consent_is_prohibited :
    disclosureProhibited .serviceCompany false false true false = true := rfl

example : disclosureProhibited .ownersCommittee false false false true = true := rfl
example : disclosureProhibited .developer true false false true = false := rfl
example : disclosureProhibited .developer false true true false = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市物业管理条例»
