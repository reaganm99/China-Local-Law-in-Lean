import Std

/- 《杭州市土地管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2003-05-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市土地管理规定»

/- 原文
第二十二条　土地使用权转让申报价格低于标定地价百分之二十（含）以上的，在同等条件下，市、县（市）人民政府有优先购买权。
-/

/- 同等条件下的土地使用权转让。申报价格至少低于标定地价百分之二十，市、县（市）人民政府有优先购买权 -/
def hasPurchasePriority (equalTerms : Prop) (declared benchmark : Nat) : Prop :=
  equalTerms ∧ 0 < benchmark ∧ 5 * declared ≤ 4 * benchmark

theorem priorityAtEightyPercent (declared benchmark : Nat)
    (equalTerms : Prop) (terms : equalTerms) (positive : 0 < benchmark)
    (atBoundary : 5 * declared = 4 * benchmark) :
    hasPurchasePriority equalTerms declared benchmark :=
  ⟨terms, positive, Nat.le_of_eq atBoundary⟩

example : hasPurchasePriority True 80 100 := by
  unfold hasPurchasePriority
  decide
example : ¬ hasPurchasePriority True 81 100 := by
  unfold hasPurchasePriority
  decide
example : ¬ hasPurchasePriority False 70 100 := by
  unfold hasPurchasePriority
  decide

/- 原文
第二十四条　农村村民出租、出卖或者以其他形式转让住房，再申请宅基地的，不予批准。村民宅基地经批准后连续两年未建成住房的，宅基地批准文件失效；仍需建房的，应当重新申请宅基地。
农村宅基地面积标准，由市、县（市）人民政府作出具体规定。
-/

/- 批准宅基地后连续未建成住房。经批准后连续两年未建成住房，批准文件失效，仍需建房时应当重新申请 -/
def homesteadApprovalExpires (approved : Prop) (unbuiltYears : Nat) : Prop :=
  approved ∧ 2 ≤ unbuiltYears

def mustReapplyForHomestead (approved stillNeedsHousing : Prop) (unbuiltYears : Nat) : Prop :=
  homesteadApprovalExpires approved unbuiltYears ∧ stillNeedsHousing

theorem reapplyAfterExpiry (approved stillNeedsHousing : Prop) (unbuiltYears : Nat)
    (expired : homesteadApprovalExpires approved unbuiltYears)
    (need : stillNeedsHousing) :
    mustReapplyForHomestead approved stillNeedsHousing unbuiltYears :=
  ⟨expired, need⟩

example : mustReapplyForHomestead True True 2 := by
  unfold mustReapplyForHomestead homesteadApprovalExpires
  decide
example : ¬ mustReapplyForHomestead True True 1 := by
  unfold mustReapplyForHomestead homesteadApprovalExpires
  decide
example : ¬ mustReapplyForHomestead True False 2 := by
  unfold mustReapplyForHomestead homesteadApprovalExpires
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市土地管理规定»
