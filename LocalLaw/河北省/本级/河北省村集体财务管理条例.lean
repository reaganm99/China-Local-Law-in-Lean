import Std

/- 《河北省村集体财务管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
-/

namespace LocalLaw.«河北省».«本级».«河北省村集体财务管理条例»

/- 原文
第二十一条　村集体所有的房屋、建筑物、机器、设备、工具、器具、大牲畜、林木、农业基本建设设施及其他劳动资料、文化设施、公益福利设施，单位价值三百元以上、使用期限一年以上的为固定资产。主要生产工具和设备，单位价值虽然低于上述规定的标准，但使用年限在一年以上的，也可列为固定资产。
村集体所有的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品为产品物资。
-/

/- 第一款固定资产价值及年限。本款所列村集体财产单位价值和使用期限分别达到三百元、一年时为固定资产。低于三百元的主要生产工具和设备达到一年使用年限时可列为固定资产。 -/
def requiredFixedAsset (listedCollectiveProperty : Bool) (valueYuan months : Nat) : Prop :=
  listedCollectiveProperty = true ∧ 300 ≤ valueYuan ∧ 12 ≤ months

def optionalFixedAsset (collectiveMainProductionToolOrEquipment : Bool)
    (valueYuan months : Nat) : Prop :=
  collectiveMainProductionToolOrEquipment = true ∧ valueYuan < 300 ∧ 12 ≤ months

theorem neither_fixed_asset_category_below_year (listed main : Bool) (value months : Nat)
    (shortUse : months < 12) :
    ¬ requiredFixedAsset listed value months ∧ ¬ optionalFixedAsset main value months := by
  constructor
  · intro h
    exact (Nat.not_lt_of_ge h.2.2) shortUse
  · intro h
    exact (Nat.not_lt_of_ge h.2.2) shortUse

example : requiredFixedAsset true 300 12 := by
  unfold requiredFixedAsset
  decide

example : optionalFixedAsset true 299 12 ∧ ¬ requiredFixedAsset true 299 12 := by
  unfold optionalFixedAsset requiredFixedAsset
  decide

example : ¬ optionalFixedAsset false 299 12 := by
  unfold optionalFixedAsset
  decide

/- 原文
第三十五条　村集体经济组织或者村民委员会的财务应当公开，收支帐目至少每半年逐笔张榜公布一次，涉及向农户收费、罚款的项目，应当分户公布，接受群众的监督。
-/

/- 收支账目公开的频次、方式及分户要求。每半年至少一次逐笔张榜公布收支账目，涉及向农户收费或罚款的项目还须分户公布。 -/
def disclosureSatisfied (itemizedPostingsInHalfYear : Nat)
    (hasHouseholdCharges hasHouseholdFines publishesByHousehold : Bool) : Prop :=
  1 ≤ itemizedPostingsInHalfYear ∧
    ((hasHouseholdCharges = true ∨ hasHouseholdFines = true) →
      publishesByHousehold = true)

theorem missing_household_breakdown (postings : Nat) (charges fines : Bool)
    (trigger : charges = true ∨ fines = true) :
    ¬ disclosureSatisfied postings charges fines false := by
  intro h
  exact Bool.false_ne_true (h.2 trigger)

example : disclosureSatisfied 1 true false true := by
  unfold disclosureSatisfied
  decide

example : disclosureSatisfied 1 false false false := by
  unfold disclosureSatisfied
  decide

example : ¬ disclosureSatisfied 0 false true true := by
  unfold disclosureSatisfied
  decide

example : ¬ disclosureSatisfied 2 false true false := by
  unfold disclosureSatisfied
  decide

end LocalLaw.«河北省».«本级».«河北省村集体财务管理条例»
