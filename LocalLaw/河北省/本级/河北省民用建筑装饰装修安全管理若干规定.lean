import Std

/- 《河北省民用建筑装饰装修安全管理若干规定》
河北省人民代表大会常务委员会 · 索引公布日 2024-01-14，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
-/

namespace LocalLaw.«河北省».«本级».«河北省民用建筑装饰装修安全管理若干规定»

/- 原文
第二条　在本省行政区域内实施民用建筑装饰装修和民用建筑装饰装修监督管理应当遵守本规定。
法律、法规对古建筑、纪念建筑物等建筑装饰装修另有规定的，从其规定。
抢险救灾及其他临时性房屋建筑和农民自建二层（含二层）以下住宅的装饰装修不适用本规定。
-/

/- 第二条第三款农民自建住宅例外。农民自建二层及以下住宅的装饰装修不适用本规定 -/
def farmerBuiltHomeExempt (farmerBuiltHome : Bool) (storeys : Nat) : Prop :=
  farmerBuiltHome = true ∧ storeys ≤ 2

theorem twoStoreyExclusion (storeys : Nat) (h : 2 < storeys) :
    ¬ farmerBuiltHomeExempt true storeys := by
  intro excluded
  exact (Nat.not_le_of_gt h) excluded.2

example : farmerBuiltHomeExempt true 2 := by
  unfold farmerBuiltHomeExempt
  decide

example : ¬ farmerBuiltHomeExempt true 3 := twoStoreyExclusion 3 (by decide)

/- 原文
第二十六条　违反本规定第十三条第二款规定，房地产开发企业未向购买人提供标注房屋建筑主体和承重结构的书面材料的，由县级以上人民政府住房城乡建设主管部门或者县级以上人民政府指定的部门责令限期改正；逾期不改正的，处五百元罚款。
-/

/- 第二十六条书面材料整改与罚款。开发企业未提供规定书面材料的，由有权部门责令限期改正，逾期不改正的罚款五百元 -/
def disclosureFine (requiredMaterialsMissing overdueUncorrected : Bool) (yuan : Nat) : Prop :=
  requiredMaterialsMissing = true ∧ overdueUncorrected = true ∧ yuan = 500

theorem fineAfterCorrectionDeadline (missing overdue : Bool) (yuan : Nat)
    (h : disclosureFine missing overdue yuan) : overdue = true ∧ yuan = 500 :=
  h.2

example : disclosureFine true true 500 := by
  unfold disclosureFine
  decide

example : ¬ disclosureFine true false 500 := by
  unfold disclosureFine
  decide

end LocalLaw.«河北省».«本级».«河北省民用建筑装饰装修安全管理若干规定»
