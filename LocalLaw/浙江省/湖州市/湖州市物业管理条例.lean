import Std

/- 《湖州市物业管理条例》
湖州市人民代表大会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市物业管理条例»

/- 原文
第二十一条　业主委员会候补委员应当符合担任业主委员会成员的条件，由业主大会选举产生，人数不超过业主委员会成员人数的二分之一。候补委员可以列席业主委员会会议，但不享有表决权。
业主委员会成员出现空缺时，从候补委员中按照得票顺序依次递补为业主委员会成员并由业主委员会予以公告。
业主委员会候补委员职务终止，参照本条例第二十条执行。
-/

/- 候补委员人数上限。候补委员的人数不得超过业主委员会成员人数的二分之一。 -/
def reserveCountWithinLimit (reserveCount memberCount : Nat) : Prop :=
  2 * reserveCount ≤ memberCount

theorem reserveCountWithinLimit_iff (reserveCount memberCount : Nat) :
    reserveCountWithinLimit reserveCount memberCount ↔ reserveCount ≤ memberCount / 2 := by
  unfold reserveCountWithinLimit
  omega

example : reserveCountWithinLimit 2 5 := by
  unfold reserveCountWithinLimit
  decide

example : ¬ reserveCountWithinLimit 3 5 := by
  unfold reserveCountWithinLimit
  decide

/- 原文
第四十四条　利用物业管理区域内业主的共有部分产生的收入，扣除合理的成本之后为公共收益，归业主共有。
业主大会成立前，前款规定的租赁经营情况等应当报送居（村）民委员会，其租赁或者经营期限不得超过前期物业服务期限，租金不得明显低于周边同类物业市场租赁价格。
业主大会成立后，物业共有部分的经营管理，应当经业主大会同意。
公共收益应当专户储存、单独列账、独立核算、定期公布。
-/

/- 业主大会成立前的共有部分租赁经营。以相同单位计量租赁或经营期限与前期物业服务期限，由事实输入表示是否报送、租金是否明显偏低。 -/
def priorSharedOperationCompliant (reported rentMateriallyBelowMarket : Bool)
    (operationTerm preliminaryServiceTerm : Nat) : Prop :=
  reported = true ∧ operationTerm ≤ preliminaryServiceTerm ∧
    rentMateriallyBelowMarket = false

theorem priorSharedOperationCompliant_iff
    (reported rentMateriallyBelowMarket : Bool) (operationTerm preliminaryServiceTerm : Nat) :
    priorSharedOperationCompliant reported rentMateriallyBelowMarket
      operationTerm preliminaryServiceTerm ↔
    ¬ (reported = false ∨ preliminaryServiceTerm < operationTerm ∨
      rentMateriallyBelowMarket = true) := by
  cases reported <;> cases rentMateriallyBelowMarket <;>
    simp [priorSharedOperationCompliant, Nat.not_lt]

example : priorSharedOperationCompliant true false 12 12 := by
  unfold priorSharedOperationCompliant
  decide

example : ¬ priorSharedOperationCompliant true false 13 12 := by
  unfold priorSharedOperationCompliant
  decide

end LocalLaw.«浙江省».«湖州市».«湖州市物业管理条例»
