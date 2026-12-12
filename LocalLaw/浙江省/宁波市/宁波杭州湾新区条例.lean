import Std

/- 《宁波杭州湾新区条例》
宁波市人民代表大会常务委员会 · 索引公布日 2015-04-13
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波杭州湾新区条例»

/- 原文
第七条　宁波市、慈溪市行政机关和法律、法规授权组织在新区设立的派出机构，符合条件的，应当按照精简、效能的原则，与新区管委会行政管理职能机构合署办公。
-/

/- 合署办公。在新区设立且符合条件的有关派出机构应当合署办公。 -/
inductive BranchAuthority where
  | ningboAgency | cixiAgency | legallyAuthorizedOrganization | other
  deriving DecidableEq

def jointOfficeRequired (authority : BranchAuthority) (inZone eligible : Bool) : Prop :=
  authority ≠ .other ∧ inZone = true ∧ eligible = true

theorem jointOfficeNeedsLocalEligibleBranch (authority : BranchAuthority)
    (inZone eligible : Bool) (h : jointOfficeRequired authority inZone eligible) :
    inZone = true ∧ eligible = true := h.2

example : jointOfficeRequired .legallyAuthorizedOrganization true true := by
  unfold jointOfficeRequired
  decide

example : ¬ jointOfficeRequired .cixiAgency true false := by
  unfold jointOfficeRequired
  decide

/- 原文
第十三条　新区的建设活动确需征收国有土地上房屋的，由慈溪市人民政府依法作出房屋征收决定。
新区管委会应当确定房屋征收实施单位，受慈溪市房屋征收部门委托，负责国有土地上房屋征收和补偿的具体工作。
-/

/- 国有土地上房屋征收。新区建设活动确需征收国有土地上房屋时，由慈溪市人民政府依法作出决定。 -/
def cixiDecisionRequired (zoneConstruction necessary stateLandHouse : Bool) : Bool :=
  zoneConstruction && necessary && stateLandHouse

theorem stateLandHouseAloneInsufficient (zoneConstruction : Bool) :
    cixiDecisionRequired zoneConstruction false true = false := by
  cases zoneConstruction <;> decide

example : cixiDecisionRequired true true true = true := by decide
example : cixiDecisionRequired true true false = false := by decide

/- 原文
第三十条　新区管理范围为：东至水云浦江，南至慈溪市庵东镇行政区域南分界线，西至建塘江和沿建塘江直线延伸段，北至宁波与嘉兴海域分界线的陆域和海域，包括建塘江以西庵东镇西三村行政区域，但四灶浦江以东、四灶浦水库以北已围滩涂及未围海域和建塘江以东慈溪农垦场区域除外。
宁波市人民政府可以按照省人民政府的决定，调整新区的管理范围。
-/

/- 条例列明的管理范围。按条例列明的一般四至和附加纳入区域判断，并扣除列明的两类除外区域。 -/
def inListedZone (withinBounds westThreeVillages eastSizaopuCoastalArea
    eastJiantangFarm : Bool) : Bool :=
  (withinBounds || westThreeVillages) && !eastSizaopuCoastalArea && !eastJiantangFarm

theorem listedExclusionsOverrideInclusion (withinBounds westThreeVillages coastal farm : Bool)
    (h : coastal = true ∨ farm = true) :
    inListedZone withinBounds westThreeVillages coastal farm = false := by
  cases h with
  | inl hc => simp [inListedZone, hc]
  | inr hf => simp [inListedZone, hf]

example : inListedZone false true false false = true := by decide
example : inListedZone true false true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波杭州湾新区条例»
