import Std

/- 《大连市住房公积金管理若干规定》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612802180543aa
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市住房公积金管理若干规定»

/- 原文
第七条　按照本市最低工资标准领取工资的职工，职工本人可以免予缴存住房公积金，其所在单位应当以当地最低工资标准为月工资基数，按照规定的比例为职工缴存住房公积金。
-/

/- 最低工资职工的本人免缴与单位缴存。员工按照本市最低工资标准领薪时本人可免缴，单位仍以当地最低工资为月工资基数按规定比例缴存 -/
def minimumWageTreatment (wage minimumWage : Nat) : Bool × Option Nat :=
  if wage = minimumWage then (true, some minimumWage) else (false, none)

theorem minimumWageExemptionPreservesEmployerBase (minimumWage : Nat) :
    minimumWageTreatment minimumWage minimumWage = (true, some minimumWage) := by
  simp [minimumWageTreatment]

example : minimumWageTreatment 2100 2100 = (true, some 2100) := by decide
example : minimumWageTreatment 2200 2100 = (false, none) := by decide

/- 原文
第二十六条　挪用住房公积金的，按照国家有关规定追回挪用的住房公积金，没收违法所得；对挪用或者批准挪用住房公积金的负责人和其他责任人员，构成犯罪的，依法追究刑事责任，尚不够刑事处罚的，依法给予降级或者撤职的行政处分。
-/

/- 挪用或批准挪用责任人员的责任分支。负责或其他责任人员构成犯罪时依法追究刑事责任，尚不够刑事处罚时依法给予降级或撤职 -/
inductive FundResponsibility where
  | criminal | demotionOrRemoval
  deriving DecidableEq

def fundResponsibility (personResponsible diversion approval criminalThreshold : Bool) :
    Option FundResponsibility :=
  if personResponsible && (diversion || approval) then
    if criminalThreshold then some .criminal else some .demotionOrRemoval
  else none

theorem responsibleApproverBelowCriminalThreshold :
    fundResponsibility true false true false = some .demotionOrRemoval := rfl

example : fundResponsibility true true false true = some .criminal := by decide
example : fundResponsibility false false true false = none := by decide

end LocalLaw.«辽宁省».«大连市».«大连市住房公积金管理若干规定»
