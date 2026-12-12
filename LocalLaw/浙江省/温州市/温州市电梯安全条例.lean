import Std

/- 《温州市电梯安全条例》
温州市人民代表大会常务委员会 · 索引公布日 2018-04-09，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
-/

namespace LocalLaw.«浙江省».«温州市».«温州市电梯安全条例»

/- 原文
第九条　电梯使用管理单位是电梯使用安全管理的责任主体。
电梯所有权人为电梯使用管理单位；所有权人委托其他单位管理的，受委托的单位为电梯使用管理单位；所有权人出租、出借配有电梯的场所，对使用管理单位有约定的，按照约定确定。
-/

/- 使用管理单位的确定。出租或出借场所有管理约定时依约定确定，否则依次考虑受托单位和所有权人 -/
def elevatorManagingUnit {Unit : Type} (owner : Unit) (delegate agreement : Option Unit)
    (leasedOrLent : Bool) : Unit :=
  let fallback := delegate.getD owner
  if leasedOrLent then agreement.getD fallback else fallback

theorem premisesAgreementControls {Unit : Type} (owner appointed : Unit)
    (delegate : Option Unit) :
    elevatorManagingUnit owner delegate (some appointed) true = appointed := rfl

example : elevatorManagingUnit 1 (some 2) (some 3) true = 3 := rfl
example : elevatorManagingUnit 1 (some 2) (some 3) false ≠ 3 := by decide
example : elevatorManagingUnit 1 (none : Option Nat) none true = 1 := rfl

/- 原文
第十五条　除法律、行政法规、省的地方性法规另有规定或者当事人另有约定外，电梯所有权人应当承担电梯修理、改造、更新、维护保养的相关费用。
-/

/- 相关费用的默认负担。对修理、改造、更新、维护保养费用，任一法定或约定例外排除本条的默认负担 -/
inductive ElevatorExpense where
  | repair | alteration | renewal | maintenance

def ownerDefaultExpense (expense : ElevatorExpense)
    (law administrativeRegulation provincialRegulation agreement : Bool) : Bool :=
  match expense with
  | .repair | .alteration | .renewal | .maintenance =>
    !(law || administrativeRegulation || provincialRegulation || agreement)

theorem defaultCostsCoverListedWork (expense : ElevatorExpense) :
    ownerDefaultExpense expense false false false false = true := by
  cases expense <;> rfl

example : ownerDefaultExpense .maintenance false false false false = true := rfl
example : ownerDefaultExpense .renewal false false true false = false := rfl
example : ownerDefaultExpense .repair false false false true = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市电梯安全条例»
