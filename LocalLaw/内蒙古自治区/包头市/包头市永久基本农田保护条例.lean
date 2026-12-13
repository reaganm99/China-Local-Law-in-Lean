import Std

/- 《包头市永久基本农田保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2019-06-28，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市永久基本农田保护条例»

/- 原文
第十二条　因依法占用或者灾毁等造成永久基本农田减少的，按照“数量不减、质量不降、布局稳定”的要求，优先在永久基本农田储备区内补充划定。
-/

/- 补充划定的三项要求。永久基本农田减少后的补充划定应保持数量、质量和布局，优先使用储备区；此处建模三项要求 -/
def meetsReplacementRequirements (quantityMaintained qualityMaintained
    layoutStable : Bool) : Bool :=
  quantityMaintained && qualityMaintained && layoutStable

theorem noQualityDeclineRequired (quantity layout : Bool) :
    meetsReplacementRequirements quantity false layout = false := by
  simp [meetsReplacementRequirements]

example : meetsReplacementRequirements true true true = true := by decide
example : meetsReplacementRequirements true true false = false := by decide

/- 原文
第二十条　违反本条例规定，违法占用或者破坏永久基本农田的，由市、旗县区人民政府自然资源部门依照国务院《基本农田保护条例》有关规定予以处罚。
-/

/- 对非法占用或破坏的处罚机关。对违反本条例而违法占用或者破坏永久基本农田的行为，由市或旗县区人民政府自然资源部门依所引规定处罚 -/
inductive FarmlandEnforcementOffice where
  | municipalNaturalResources
  | bannerCountyOrDistrictNaturalResources
  | other
  deriving DecidableEq

def farmlandPenaltyAuthority (office : FarmlandEnforcementOffice)
    (unlawfulOccupation unlawfulDamage : Bool) : Bool :=
  (decide (office = .municipalNaturalResources) ||
    decide (office = .bannerCountyOrDistrictNaturalResources)) &&
    (unlawfulOccupation || unlawfulDamage)

theorem illegalOccupationRequiresNaturalResourcesDepartment
    (office : FarmlandEnforcementOffice) (damage : Bool) :
    farmlandPenaltyAuthority office true damage = true ↔
      office = .municipalNaturalResources ∨ office = .bannerCountyOrDistrictNaturalResources := by
  simp [farmlandPenaltyAuthority, Bool.or_eq_true]

example : farmlandPenaltyAuthority .bannerCountyOrDistrictNaturalResources false true = true := by
  decide

example : farmlandPenaltyAuthority .other true true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市永久基本农田保护条例»
