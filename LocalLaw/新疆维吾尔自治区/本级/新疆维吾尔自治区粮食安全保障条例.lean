import Std

/- 《新疆维吾尔自治区粮食安全保障条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区粮食安全保障条例»

/- 原文
第二十三条　地方政府储备粮管理费用按粮权属性由同级人民政府承担。县级以上人民政府应当建立和完善本级人民政府粮食储备运营管理制度，建立储备管理费用动态调整机制。
地方政府储备粮因不可抗力造成损失的，由粮权所属人民政府按规定予以核销。
-/

/- 地方政府储备粮损失核销。地方政府储备粮因不可抗力造成损失的，由粮权所属人民政府按规定核销。 -/
def reserveLossWriteoff (ownershipGovernment actingGovernment : Nat)
    (forceMajeureCausedLoss followsRules : Prop) : Prop :=
  forceMajeureCausedLoss ∧ followsRules ∧ actingGovernment = ownershipGovernment

theorem writeoffRequiresOwnershipGovernment {owner actor : Nat} {cause rules : Prop}
    (h : reserveLossWriteoff owner actor cause rules) : actor = owner :=
  h.2.2

example : reserveLossWriteoff 3 3 True True := ⟨True.intro, True.intro, rfl⟩

example : ¬ reserveLossWriteoff 3 4 True True := by
  simp [reserveLossWriteoff]

/- 原文
第二十七条　从事收购、加工、批发销售的粮食企业应当保持不少于上年度日均经营量五倍的粮食库存，批发销售的个体工商户和销售粮食的大型超市应当保持不少于上年度日均经营量三倍的粮食库存。
特定情形下，由自治区粮食和储备行政管理部门提出粮食企业实行最低、最高库存量的标准和具体实施时间，报自治区人民政府批准后向社会公布并实施。
-/

/- 粮食经营主体的常规库存下限。从事收购、加工、批发销售的粮食企业适用上年度日均经营量五倍的库存下限，批发销售个体工商户和销售粮食的大型超市适用三倍下限。 -/
inductive GrainStockOperator where
  | grainEnterprise
  | wholesaleIndividual
  | largeSupermarket

def regularGrainStock (operator : GrainStockOperator) (daily stock : Nat) : Prop :=
  match operator with
  | .grainEnterprise => 5 * daily ≤ stock
  | .wholesaleIndividual | .largeSupermarket => 3 * daily ≤ stock

theorem enterpriseStockMeetsRetailThreshold {daily stock : Nat}
    (h : regularGrainStock .grainEnterprise daily stock) :
    regularGrainStock .wholesaleIndividual daily stock ∧
    regularGrainStock .largeSupermarket daily stock := by
  change 5 * daily ≤ stock at h
  change 3 * daily ≤ stock ∧ 3 * daily ≤ stock
  have smaller : 3 * daily ≤ 5 * daily := Nat.mul_le_mul_right daily (by decide)
  exact ⟨Nat.le_trans smaller h, Nat.le_trans smaller h⟩

example : regularGrainStock .largeSupermarket 10 30 := by
  change 3 * 10 ≤ 30
  decide

example : ¬ regularGrainStock .grainEnterprise 10 49 := by
  change ¬ 5 * 10 ≤ 49
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区粮食安全保障条例»
