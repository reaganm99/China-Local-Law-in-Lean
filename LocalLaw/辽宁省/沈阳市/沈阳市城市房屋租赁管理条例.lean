import Std

/- 《沈阳市城市房屋租赁管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2007-10-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市房屋租赁管理条例»

/- 原文
第五条　取得房屋所有权证明的城市房屋，方可出租。
-/

/- 城市房屋出租的产权证明门槛。取得房屋所有权证明才满足本条的出租前提 -/
def urbanRentalProofAccepted (isUrbanHouse hasOwnershipProof : Bool) : Bool :=
  isUrbanHouse && hasOwnershipProof

theorem ownershipProofNecessary (isUrbanHouse : Bool) :
    urbanRentalProofAccepted isUrbanHouse false = false := by
  cases isUrbanHouse <;> rfl
example : urbanRentalProofAccepted true true = true := rfl
example : urbanRentalProofAccepted true false = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市房屋租赁管理条例»
