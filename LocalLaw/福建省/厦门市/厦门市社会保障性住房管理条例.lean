import Std

/- 《厦门市社会保障性住房管理条例》
厦门市人民代表大会常务委员会 · 索引公布日 2014-08-07
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市社会保障性住房管理条例»

/- 原文
第四十六条　违反本条例规定，应当退出社会保障性住房或者原政府优惠政策住房而未退出的，自应当收回之日起按市场租金标准缴交租金，并可给予三个月的过渡期；过渡期满仍拒不退出的，按照应交市场租金的一倍处以罚款，并由市住房保障行政管理部门依法申请强制执行。
-/

/- 社会保障性住房及原政府优惠政策住房的逾期退出后果。应当退出而未退出的，自应当收回之日起按市场标准缴租。给予过渡期后，期满仍拒不退出的，罚款为应交市场租金的一倍。 -/
def overdueHousingRentRequired (mustExit hasExited : Bool) : Bool :=
  mustExit && !hasExited

def housingExitFine (mustExit hasExited transitionExpired stillRefuses : Bool)
    (marketRentDue : Nat) : Option Nat :=
  if overdueHousingRentRequired mustExit hasExited && transitionExpired && stillRefuses
  then some marketRentDue
  else none

theorem refusalAfterTransitionFineEqualsMarketRent (mustExit hasExited : Bool) (marketRentDue : Nat)
    (overdue : overdueHousingRentRequired mustExit hasExited = true) :
    housingExitFine mustExit hasExited true true marketRentDue = some marketRentDue := by
  simp [housingExitFine, overdue]

example : housingExitFine true false true true 2000 = some 2000 := by decide
example : housingExitFine true false false true 2000 = none := by decide
example : housingExitFine true true true false 2000 = none := by decide

end LocalLaw.«福建省».«厦门市».«厦门市社会保障性住房管理条例»
