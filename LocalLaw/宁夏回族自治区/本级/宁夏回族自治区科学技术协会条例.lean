import Std

/- 《宁夏回族自治区科学技术协会条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2000-07-21，施行日 2000-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区科学技术协会条例»

/- 原文
第十条　各级科协代表大会和它选举产生的委员会是本级科协的领导机构，变更或者撤销选举产生的科协领导机构，必须按照科协章程规定程序进行，并报上一级科协备案。
-/

/- 选举产生的科协领导机构的变更及撤销。变更或撤销选举产生的领导机构，必须按科协章程程序进行并向上一级科协备案。 -/
def leadershipProcedureSatisfied
    (elected changed revoked followedCharter filedWithUpperAssociation : Bool) : Bool :=
  !(elected && (changed || revoked)) || (followedCharter && filedWithUpperAssociation)

theorem electedLeadershipChangeRequiresFiling
    (revoked followedCharter filedWithUpperAssociation : Bool)
    (satisfied : leadershipProcedureSatisfied true true revoked followedCharter
      filedWithUpperAssociation = true) : filedWithUpperAssociation = true := by
  cases filedWithUpperAssociation <;> cases followedCharter <;> cases revoked <;>
    simp_all [leadershipProcedureSatisfied]

example : leadershipProcedureSatisfied true false true true true = true := by decide
example : leadershipProcedureSatisfied true false true true false = false := by decide

/- 原文
第二十四条　各级人民政府划拨给科协的经费应当列入年度财政预算；对科协科普专项经费的投入，应当随着财政收入的增加予以增加。
科协经费的收支接受财政、审计部门的监督和检查。
-/

/- 年度财政预算和科普专项经费增量。政府划拨给科协的经费列入年度财政预算，财政收入增加时科普专项经费投入也应增加。 -/
def associationBudgetRequirements
    (allocated includedInAnnualBudget : Bool)
    (oldRevenue newRevenue oldFunding newFunding : Nat) : Prop :=
  (allocated = true → includedInAnnualBudget = true) ∧
    (oldRevenue < newRevenue → oldFunding < newFunding)

theorem risingRevenueRequiresHigherOutreachFunding
    (allocated includedInAnnualBudget : Bool)
    (oldRevenue newRevenue oldFunding newFunding : Nat)
    (requirements : associationBudgetRequirements allocated includedInAnnualBudget
      oldRevenue newRevenue oldFunding newFunding)
    (revenueRose : oldRevenue < newRevenue) : oldFunding < newFunding :=
  requirements.2 revenueRose

example : associationBudgetRequirements true true 100 110 10 11 := by
  unfold associationBudgetRequirements
  decide

example : ¬ associationBudgetRequirements true true 100 110 10 10 := by
  unfold associationBudgetRequirements
  decide

example : ¬ associationBudgetRequirements true false 100 100 10 10 := by
  unfold associationBudgetRequirements
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区科学技术协会条例»
