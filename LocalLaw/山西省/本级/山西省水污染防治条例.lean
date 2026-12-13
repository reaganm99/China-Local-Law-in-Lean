import Std

/- 《山西省水污染防治条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-07-31，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
-/

namespace LocalLaw.«山西省».«本级».«山西省水污染防治条例»

/- 原文
第六条　省、市、县、乡实行河长制，分级分段组织领导本行政区域河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、水环境风险防控等工作。
-/

/- 河长制分级分段组织。省、市、县、乡对本行政区域内河流、湖泊分级分段组织相关治理工作 -/
inductive RiverChiefLevel where
  | province | city | county | township | other
  deriving DecidableEq

inductive WaterBody where
  | river | lake | other
  deriving DecidableEq

def riverChiefOrganizationApplies (level : RiverChiefLevel)
    (water : WaterBody) (inJurisdiction : Bool) : Bool :=
  inJurisdiction && level != .other && water != .other

theorem allFourLevelsCoverLocalRiversAndLakes (level : RiverChiefLevel)
    (supported : level ≠ .other) :
    riverChiefOrganizationApplies level .river true = true ∧
    riverChiefOrganizationApplies level .lake true = true := by
  cases level <;> first | contradiction | decide

example : riverChiefOrganizationApplies .township .lake true = true := by decide
example : riverChiefOrganizationApplies .county .river false = false := by decide

/- 原文
第二十六条　道路交通除雪铲冰作业应当以机械及人工除雪为主、融雪剂融雪为辅，严格控制融雪剂使用量，减少融雪剂对水环境的影响。
-/

/- 道路交通除雪铲冰。机械及人工除雪为主，使用融雪剂时仅作辅助并严格控制用量 -/
structure SnowRemovalPlan where
  mechanicalAndManualPrimary : Bool
  usesDeicer : Bool
  deicerSupplemental : Bool
  deicerQuantityControlled : Bool

def snowRemovalConforms (plan : SnowRemovalPlan) : Bool :=
  plan.mechanicalAndManualPrimary &&
    (!plan.usesDeicer || (plan.deicerSupplemental && plan.deicerQuantityControlled))

theorem supplementalDeicerRequiresPrimaryRemovalAndControl (plan : SnowRemovalPlan)
    (used : plan.usesDeicer = true) (conforms : snowRemovalConforms plan = true) :
    plan.mechanicalAndManualPrimary = true ∧ plan.deicerSupplemental = true ∧
      plan.deicerQuantityControlled = true := by
  simpa [snowRemovalConforms, used, Bool.and_eq_true] using conforms

example : snowRemovalConforms ⟨true, true, true, true⟩ = true := by decide
example : snowRemovalConforms ⟨true, true, true, false⟩ = false := by decide
example : snowRemovalConforms ⟨true, false, false, false⟩ = true := by decide

end LocalLaw.«山西省».«本级».«山西省水污染防治条例»
