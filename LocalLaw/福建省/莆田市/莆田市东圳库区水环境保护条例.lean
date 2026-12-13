import Std

/- 《莆田市东圳库区水环境保护条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市东圳库区水环境保护条例»

/- 原文
第十条　一级保护区的水质标准不得低于国家《地表水环境质量标准》Ⅱ类标准。
二级保护区的水质标准不得低于国家《地表水环境质量标准》Ⅲ类标准，并保证流入一级保护区的水质符合规定的标准。
-/

/- 两级保护区水质标准。以序数表示水质等级，数值越小表示要求越高。二级保护区另须保证流入一级保护区的水质符合规定。 -/
def meetsGradeFloor (primary : Bool) (grade : Nat) (inflowCompliant : Bool) : Prop :=
  1 ≤ grade ∧ (if primary then grade ≤ 2 else grade ≤ 3 ∧ inflowCompliant = true)

theorem secondaryGradeAboveThreeFails (grade : Nat) (inflowCompliant : Bool)
    (belowStandard : 3 < grade) : ¬ meetsGradeFloor false grade inflowCompliant := by
  intro compliant
  exact Nat.not_le_of_lt belowStandard compliant.2.1

example : meetsGradeFloor false 3 true := by
  unfold meetsGradeFloor
  decide
example : ¬ meetsGradeFloor false 3 false := by
  unfold meetsGradeFloor
  decide

/- 原文
第四十条　对一级保护区内的违法行为，市人民政府及其有关部门和城厢区人民政府可以在其法定权限内委托东圳水库管理机构实施行政处罚，法律、法规规定不得委托的除外。
东圳水库管理机构应当在委托权限内依法实施行政处罚。
-/

/- 一级保护区行政处罚委托。合格的委托主体对一级保护区内违法行为可在法定权限内委托，法律、法规禁止委托时排除。 -/
def mayDelegatePenalty (eligibleAuthority inPrimaryZone withinStatutoryPowers
    barredByLawOrRegulation : Bool) : Bool :=
  eligibleAuthority && inPrimaryZone && withinStatutoryPowers && !barredByLawOrRegulation

theorem statutoryBarPrecludesDelegation (eligibleAuthority inPrimaryZone withinStatutoryPowers : Bool) :
    mayDelegatePenalty eligibleAuthority inPrimaryZone withinStatutoryPowers true = false := by
  simp [mayDelegatePenalty]

example : mayDelegatePenalty true true true false = true := by decide
example : mayDelegatePenalty true true true true = false := by decide

end LocalLaw.«福建省».«莆田市».«莆田市东圳库区水环境保护条例»
