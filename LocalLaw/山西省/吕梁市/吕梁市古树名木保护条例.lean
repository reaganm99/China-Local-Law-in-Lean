import Std

/- 《吕梁市古树名木保护条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2021-08-04，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市古树名木保护条例»

/- 原文
第十一条　古树实行分级保护：
（一）树龄五百年以上的树木为一级古树，实行一级保护；
（二）树龄三百年以上不满五百年的树木为二级古树，实行 二级保护；
（三）树龄一百年以上不满三百年的树木为三级古树，实行 三级保护。
城市建成区范围内的三级古树实行二级保护，二级古树实行 一级保护。
城市建成区范围内树龄八十年以上不满一百年的树木作为古树后续资源，参照古树实行三级保护。
名木不受树龄限制，实行一级保护。
-/

/- 古树等级及保护级别。按树龄分级，并适用建成区上调及名木特别规则 -/
inductive Protection where
  | first | second | third
  deriving DecidableEq

def ancientTreeGrade (age : Nat) : Option Protection :=
  if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

def treeProtection (age : Nat) (builtUp notable : Bool) : Option Protection :=
  if notable then some .first
  else
    match ancientTreeGrade age, builtUp with
    | some .second, true => some .first
    | some .third, true => some .second
    | none, true => if 80 ≤ age then some .third else none
    | grade, _ => grade

theorem urbanThirdClassProtection (age : Nat)
    (h : ancientTreeGrade age = some .third) :
    treeProtection age true false = some .second := by
  simp [treeProtection, h]

example : treeProtection 80 true false = some .third := by decide
example : treeProtection 80 false false = none := by decide
example : treeProtection 0 false true = some .first := by decide

/- 原文
第二十二条　县（市、区）人民政府应当对认定公布的古树
名木保护经费按每年株均不低于一千元列入同级财政预算，市人
民政府应当对认定公布的一级古树及名木按每年株均一千元给予补助，统筹用于古树名木资源普查、认定、检查、养护、宣传、
培训、科研等费用。古树群的保护经费根据实际需要列入市、县（市、区）财政预算。
-/

/- 已认定公布的单株年度经费。县级财政预算按每株每年不少于一千元计算，一级古树及名木另适用市级补助 -/
def countyTreeBudgetMeetsFloor (published : Bool) (annualPerTree : Nat) : Prop :=
  published = true → 1000 ≤ annualPerTree

def cityTreeSubsidy (published firstGrade notable : Bool) : Nat :=
  if published && (firstGrade || notable) then 1000 else 0

theorem belowCountyTreeBudgetFloor (annualPerTree : Nat) (h : annualPerTree < 1000) :
    ¬ countyTreeBudgetMeetsFloor true annualPerTree := by
  intro meets
  exact (Nat.not_le_of_gt h) (meets rfl)

example : countyTreeBudgetMeetsFloor true 1000 := by
  unfold countyTreeBudgetMeetsFloor
  decide
example : ¬ countyTreeBudgetMeetsFloor true 999 := by
  unfold countyTreeBudgetMeetsFloor
  decide
example : cityTreeSubsidy true false true = 1000 := by decide
example : cityTreeSubsidy true false false = 0 := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市古树名木保护条例»
