import Std

/- 《江苏省城市房地产交易管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
-/

namespace LocalLaw.«江苏省».«本级».«江苏省城市房地产交易管理条例»

/- 原文
第二十条　房地产抵押，是指抵押人以其合法的房地产，以不转移占有的方式向抵押权人提供担保的行为。
合法拥有的房地产、在建工程以及预购的商品房，可以设定抵押权。
以在建工程、预购的商品房设定抵押权，所担保的债权仅限于建造该工程、购买该商品房的贷款。但已以自有资金付清该工程全部建造款、该商品房全部购房款的不在此限。
-/

/- 在建工程及预购商品房抵押的债权限缩。在建工程或预购商品房所担保债权限于相应的建造或购买贷款，以自有资金付清全部价款时为例外。 -/
inductive SpecialMortgageCollateral where
  | constructionProject | presoldHome

inductive MortgageDebtPurpose where
  | buildThatProject | purchaseThatHome | other
  deriving DecidableEq

def satisfiesMortgageDebtLimit (collateral : SpecialMortgageCollateral)
    (purpose : MortgageDebtPurpose) (fullyPaidWithOwnFunds : Bool) : Prop :=
  fullyPaidWithOwnFunds = true ∨
    purpose = match collateral with
    | .constructionProject => .buildThatProject
    | .presoldHome => .purchaseThatHome

theorem unpaidProjectRequiresConstructionLoan (purpose : MortgageDebtPurpose) :
    satisfiesMortgageDebtLimit .constructionProject purpose false ↔
      purpose = .buildThatProject := by
  simp [satisfiesMortgageDebtLimit]

example : satisfiesMortgageDebtLimit .presoldHome .other true := by
  unfold satisfiesMortgageDebtLimit
  decide

example : ¬ satisfiesMortgageDebtLimit .presoldHome .buildThatProject false := by
  unfold satisfiesMortgageDebtLimit
  decide

/- 原文
第三十一条　公有住房和廉租房租金按照国家和省有关规定执行，其他房屋租金由租赁双方协商议定。
以营利为目的，房屋所有权人将以划拨方式取得使用权的国有土地上建设的房屋出租的，应当按照国务院的规定将租金中所含土地收益上缴国家。
-/

/- 租金所含土地收益的上缴条件。房屋所有权人为营利出租建在以划拨方式取得使用权的国有土地上的房屋，应依规定将租金所含土地收益上缴国家。 -/
def mustRemitRentLandProceeds (ownerLeasesHome forProfit stateOwnedLand
    landUseAcquiredByAllocation : Bool) : Prop :=
  ownerLeasesHome = true ∧ forProfit = true ∧ stateOwnedLand = true ∧
    landUseAcquiredByAllocation = true

theorem nonAllocatedLandDoesNotTriggerRemittance (ownerLeasesHome forProfit stateOwnedLand : Bool) :
    ¬ mustRemitRentLandProceeds ownerLeasesHome forProfit stateOwnedLand false := by
  simp [mustRemitRentLandProceeds]

example : mustRemitRentLandProceeds true true true true := by
  unfold mustRemitRentLandProceeds
  decide

example : ¬ mustRemitRentLandProceeds true false true true := by
  unfold mustRemitRentLandProceeds
  decide

end LocalLaw.«江苏省».«本级».«江苏省城市房地产交易管理条例»
