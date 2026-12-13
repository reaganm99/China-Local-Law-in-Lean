import Std

/- 《内蒙古自治区固体废物污染防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区固体废物污染防治条例»

/- 原文
第十七条　产生工业固体废物的开发区、工业园区应当配套建设工业固体废物集中处置场所。
-/

/- 开发区和工业园区的工业固体废物集中处置场所。产生工业固体废物的开发区和工业园区应当配套建设集中处置场所。 -/
def disposalSiteRequired
    (developmentZone industrialPark generatesIndustrialWaste : Bool) : Bool :=
  (developmentZone || industrialPark) && generatesIndustrialWaste

theorem industrialDisposalRequiresWasteGeneration (developmentZone industrialPark : Bool) :
    disposalSiteRequired developmentZone industrialPark false = false := by
  simp [disposalSiteRequired]

example : disposalSiteRequired false true true = true := by decide
example : disposalSiteRequired false false true = false := by decide

/- 原文
第二十九条　自治区人民政府根据国家有关规定，可以与周边相邻省、自治区人民政府协商建立跨区域危险废物污染的联防联控机制，统筹协调危险废物污染防治跨区域合作事项，推动危险废物污染防治工作。
相邻的盟行政公署、设区的市人民政府之间可以合作建设区域性危险废物集中处置设施、场所，鼓励就近转移、利用、集中处置危险废物。
-/

/- 相邻盟市间合作建设区域性危险废物集中处置设施、场所。相邻的盟行政公署、设区的市人民政府之间可以合作建设。 -/
inductive LocalAuthority where
  | leagueOffice
  | districtCityGovernment
  | other
  deriving DecidableEq

def listedLocalAuthority : LocalAuthority → Bool
  | .leagueOffice | .districtCityGovernment => true
  | .other => false

def regionalDisposalCooperation (adjacent : Bool) (left right : LocalAuthority) : Bool :=
  adjacent && listedLocalAuthority left && listedLocalAuthority right

theorem regionalCooperationRequiresEligibleNeighbors (adjacent : Bool) (left right : LocalAuthority)
    (eligible : regionalDisposalCooperation adjacent left right = true) :
    adjacent = true ∧ listedLocalAuthority left = true ∧ listedLocalAuthority right = true := by
  simpa [regionalDisposalCooperation, Bool.and_eq_true, and_assoc] using eligible

example : regionalDisposalCooperation true .leagueOffice .districtCityGovernment = true := by decide
example : regionalDisposalCooperation false .leagueOffice .districtCityGovernment = false := by decide
example : regionalDisposalCooperation true .leagueOffice .other = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区固体废物污染防治条例»
