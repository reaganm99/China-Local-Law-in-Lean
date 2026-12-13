import Std

/- 《郑州市农村财务管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2005-04-22
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市农村财务管理条例»

/- 原文
第十条　因有提供虚假财务会计报告、做假帐、隐匿或者故意销毁会计资料、贪污、挪用公款、职务侵占等与会计职务有关的违法行为被依法追究刑事责任的人员，不得从事财会工作。
-/

/- 刑事责任导致的财会任职限制。因与会计职务有关的违法行为被依法追究刑事责任的人员不得从事财会工作 -/
def accountingWorkBarApplies (accountingRelatedOffense criminalLiabilityPursued : Bool) : Bool :=
  accountingRelatedOffense && criminalLiabilityPursued

theorem accountingOffenseWithCriminalLiabilityBarsWork (related pursued : Bool)
    (hRelated : related = true) (hPursued : pursued = true) :
    accountingWorkBarApplies related pursued = true := by
  simp [accountingWorkBarApplies, hRelated, hPursued]

example : accountingWorkBarApplies true true = true := by decide
example : accountingWorkBarApplies true false = false := by decide
example : accountingWorkBarApplies false true = false := by decide

/- 原文
第三十五条　违反本条例的行为，同时又违反其他法律、法规的，有关主管部门还应按照有关法律、法规的规定处罚。但同一违法行为不得重复罚款。罚款一律缴同级财政。
-/

/- 同一违法行为罚款及缴库。同一违法行为不得重复罚款，罚款一律缴同级财政 -/
def fineHandlingComplies (finesForSameViolation : Nat) (allFinesRemittedToSameLevel : Bool) : Bool :=
  decide (finesForSameViolation ≤ 1) &&
    (decide (finesForSameViolation = 0) || allFinesRemittedToSameLevel)

theorem remittanceCannotCureDuplicateFine (fines : Nat) (h : 2 ≤ fines) :
    fineHandlingComplies fines true = false := by
  have noSingleFine : ¬ fines ≤ 1 := by omega
  simp [fineHandlingComplies, noSingleFine]

example : fineHandlingComplies 1 true = true := by decide
example : fineHandlingComplies 1 false = false := by decide
example : fineHandlingComplies 2 true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市农村财务管理条例»
