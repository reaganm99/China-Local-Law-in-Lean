import Std

/- 《沈阳市住房公积金管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2003-12-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市住房公积金管理条例»

/- 原文
第十五条　职工按照市人民政府规定的最低工资标准领取工资的，职工个人可以免缴住房公积金，职工所在单位应当以市人民政府规定的最低工资标准为基数，按照规定的缴存比例为职工缴存住房公积金。
-/

/- 领取市定最低工资时的公积金缴存。领取市定最低工资时存在职工个人免缴选择，单位仍按该工资基数和规定比例为职工缴存。 -/
def minimumWageEmployerTerms (wage minimum prescribedRate : Nat)
    (_employeeWaives : Bool) : Option (Nat × Nat) :=
  if wage = minimum then some (minimum, prescribedRate) else none

theorem minimumWageEmployerTermsIndependentOfWaiver (wage minimum prescribedRate : Nat)
    (employeeWaives : Bool) (atMinimum : wage = minimum) :
    minimumWageEmployerTerms wage minimum prescribedRate employeeWaives =
      some (minimum, prescribedRate) := by
  simp [minimumWageEmployerTerms, atMinimum]

example : minimumWageEmployerTerms 2000 2000 5 true = some (2000, 5) := rfl
example : minimumWageEmployerTerms 2001 2000 5 true = none := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市住房公积金管理条例»
