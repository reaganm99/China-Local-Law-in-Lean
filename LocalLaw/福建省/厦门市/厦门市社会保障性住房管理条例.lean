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


/- 《厦门市社会保障性住房管理条例》
厦门市人民代表大会常务委员会 · 索引公布日 2014-08-07
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市社会保障性住房管理条例».Extra17

/- 原文
第十七条　符合申请条件的每一家庭只能申请一套社会保障性住房。
-/

/- 家庭申请套数。每一符合条件的家庭最多申请一套社会保障性住房。 -/
def familyHousingApplicationAllowed (eligible : Bool) (units : Nat) : Bool :=
  eligible && decide (units ≤ 1)
theorem eligibleFamilyHousingCap (units : Nat) :
    familyHousingApplicationAllowed true units = true ↔ units ≤ 1 := by
  simp [familyHousingApplicationAllowed]
example : familyHousingApplicationAllowed true 1 = true := by decide
example : familyHousingApplicationAllowed true 2 = false := by decide
example : familyHousingApplicationAllowed false 1 = false := by decide

/- 原文
第二十七条　社会保障性住房的租金补助、租赁补贴经费，纳入相关支付单位的部门预算。
-/

/- 补助预算归属。社会保障性住房租金补助与租赁补贴经费均纳入相关支付单位部门预算。 -/
def housingSupportDepartmentBudget (rentAssistanceInPayingDepartmentBudget leaseSubsidyInPayingDepartmentBudget : Bool) : Bool :=
  rentAssistanceInPayingDepartmentBudget && leaseSubsidyInPayingDepartmentBudget

theorem housingSupportDepartmentBudgetIff (rentAssistanceInPayingDepartmentBudget leaseSubsidyInPayingDepartmentBudget : Bool) :
    housingSupportDepartmentBudget rentAssistanceInPayingDepartmentBudget leaseSubsidyInPayingDepartmentBudget = true ↔ rentAssistanceInPayingDepartmentBudget = true ∧ leaseSubsidyInPayingDepartmentBudget = true := by
  simp [housingSupportDepartmentBudget, Bool.and_eq_true]

example : housingSupportDepartmentBudget true true = true := by decide
example : housingSupportDepartmentBudget false true = false := by decide
example : housingSupportDepartmentBudget true false = false := by decide

/- 原文
第三十四条　社会保障性住房住户在居住期间发生收入、人口变动等情况，需调整租金补助、物业服务费补助、房型的，住户可持申请材料向街道办事处（镇人民政府）申请。
-/

/- 住户申请调整程序。在住期间收入、人口等变动需调整租金补助、物业服务补助或房型时，住户持材料向街道办或镇政府申请。 -/
def housingAdjustmentApplication (currentResident relevantChange adjustmentNeeded carriesMaterials
    streetOffice townGovernment : Bool) : Bool :=
  currentResident && relevantChange && adjustmentNeeded && carriesMaterials && (streetOffice || townGovernment)
theorem housingAdjustmentApplicationIff (currentResident relevantChange adjustmentNeeded carriesMaterials
    streetOffice townGovernment : Bool) :
    housingAdjustmentApplication currentResident relevantChange adjustmentNeeded carriesMaterials
      streetOffice townGovernment = true ↔ currentResident = true ∧ relevantChange = true ∧
      adjustmentNeeded = true ∧ carriesMaterials = true ∧ (streetOffice = true ∨ townGovernment = true) := by
  simp [housingAdjustmentApplication, Bool.and_eq_true, Bool.or_eq_true, and_assoc]
example : housingAdjustmentApplication true true true true false true = true := by decide
example : housingAdjustmentApplication true true true false false true = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市社会保障性住房管理条例».Extra17
