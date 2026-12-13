import Std

/- 《濮阳市城乡供水条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市城乡供水条例»

/- 原文
第十八条　城乡供水设施的管理和维护责任以注册水表为界，注册水表用水端之前的供水设施由供水企业负责管理和维护，注册水表用水端之后的供水设施由用水户或者产权人负责管理和维护。
-/

/- 注册水表用水端前后的管理维护主体。用水端之前由供水企业负责，之后由用水户或者产权人负责。 -/
inductive SupplyParty where
  | supplier | waterUser | owner

def responsibleForSupplyFacility (beforeOutlet : Bool) (party : SupplyParty) : Bool :=
  match beforeOutlet, party with
  | true, .supplier => true
  | false, .waterUser => true
  | false, .owner => true
  | _, _ => false

theorem downstreamUserOrOwner :
    responsibleForSupplyFacility false .waterUser = true ∧
    responsibleForSupplyFacility false .owner = true := by decide

example : responsibleForSupplyFacility true .supplier = true := by decide
example : responsibleForSupplyFacility false .supplier = false := by decide

/- 原文
第四十一条　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区城乡供水监督管理工作。
-/

/- 城乡供水监督管理的授权和地域。三个列名管委会依照本条例，在市人民政府授权及本辖区范围内开展相关工作。 -/
inductive AreaCommittee where
  | economicDevelopment | puyangIndustrialPark | urbanRuralIntegration | other

def supervisesWaterSupply (committee : AreaCommittee) (cityAuthorized ownArea : Bool) : Bool :=
  let named := match committee with
    | .economicDevelopment | .puyangIndustrialPark | .urbanRuralIntegration => true
    | .other => false
  cityAuthorized && ownArea && named

theorem noDutyWithoutMunicipalAuthorization (committee : AreaCommittee) (ownArea : Bool) :
    supervisesWaterSupply committee false ownArea = false := by
  simp [supervisesWaterSupply]

example : supervisesWaterSupply .urbanRuralIntegration true true = true := by decide
example : supervisesWaterSupply .puyangIndustrialPark true false = false := by decide
example : supervisesWaterSupply .other true true = false := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市城乡供水条例»
