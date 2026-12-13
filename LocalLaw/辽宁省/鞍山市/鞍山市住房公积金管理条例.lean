import Std

/- 《鞍山市住房公积金管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市住房公积金管理条例»

/- 原文
第四条　本市行政区域内的下列单位（以下统称单位）应当为其在职职工缴存住房公积金：
（一）国家机关、事业单位；
（二）国有企业、城镇集体企业；
（三）城镇私营企业及其他城镇企业或者经济组织；
（四）社会团体、民办非企业单位；
（五）外国和港、澳、台以及外省、市的企业和其他组织常驻本市的分支机构或者代表机构。
-/

/- 单位为在职职工缴存住房公积金。在本市行政区域内的列明单位应为在职职工缴存。第五项还要求外地或境外企业、组织的分支机构或者代表机构常驻本市。 -/
inductive UnitKind where
  | publicBody
  | stateOrUrbanCollectiveEnterprise
  | urbanEnterpriseOrEconomicOrganization
  | associationOrNonEnterpriseUnit
  | outsideBranchOrRepresentativeOffice
  | other

def coveredUnit (kind : UnitKind) (permanentlyBasedInCity : Bool) : Bool :=
  match kind with
  | .outsideBranchOrRepresentativeOffice => permanentlyBasedInCity
  | .other => false
  | _ => true

def mustContribute (kind : UnitKind) (inCity currentEmployee permanentlyBasedInCity : Bool) : Bool :=
  inCity && currentEmployee && coveredUnit kind permanentlyBasedInCity

theorem outsideOfficeCoverage (currentEmployee permanentlyBasedInCity : Bool) :
    mustContribute .outsideBranchOrRepresentativeOffice true currentEmployee permanentlyBasedInCity =
      (currentEmployee && permanentlyBasedInCity) := by
  rfl

example : mustContribute .outsideBranchOrRepresentativeOffice true true true = true := by decide
example : mustContribute .outsideBranchOrRepresentativeOffice true true false = false := by decide
example : mustContribute .publicBody true false false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市住房公积金管理条例»


/- 《鞍山市住房公积金管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市住房公积金管理条例».Extra16

/- 原文
第十六条　职工个人住房公积金月缴存额为职工缴存基数乘以职工住房公积金缴存比例。单位为职工缴存的住房公积金月缴存额为职工缴存基数乘以单位住房公积金缴存比例。
-/

/- 职工与单位各自的住房公积金月缴存额。分别以职工缴存基数乘以个人及单位缴存比例。比例由分子和正分母表示，结果保留为精确分数，条文未规定舍入。 -/
structure Rate where
  numerator : Nat
  denominator : Nat
  positive : 0 < denominator

def exactAmount (base : Nat) (rate : Rate) : Nat × Nat :=
  (base * rate.numerator, rate.denominator)

def monthlyContributions (base : Nat) (workerRate employerRate : Rate) :
    (Nat × Nat) × (Nat × Nat) :=
  (exactAmount base workerRate, exactAmount base employerRate)

theorem employerRateDoesNotChangeWorkerAmount (base : Nat) (worker first second : Rate) :
    (monthlyContributions base worker first).1 = (monthlyContributions base worker second).1 ∧
    (monthlyContributions base worker second).2 = exactAmount base second := by
  exact ⟨rfl, rfl⟩

example : monthlyContributions 5000 ⟨7, 100, by decide⟩ ⟨12, 100, by decide⟩ =
    ((35000, 100), (60000, 100)) := by decide
example : monthlyContributions 5000 ⟨7, 100, by decide⟩ ⟨12, 100, by decide⟩ ≠
    ((60000, 100), (35000, 100)) := by decide

/- 原文
第十八条　新参加工作的职工从参加工作的第二个月开始缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。
单位新调入的职工从调入单位发放工资之日起缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。
-/

/- 新参加工作及新调入职工的起缴与金额。新参加工作从第二个月起缴；新调入从调入单位发放工资之日起缴。起缴后的月额为本人当月工资乘个人比例，以精确分数表示，月份和日期使用同一时间尺度内的顺序值。 -/
def newWorkerAmount (employmentMonth currentMonth wage : Nat) (rate : Rate) :
    Option (Nat × Nat) :=
  if employmentMonth < currentMonth then some (exactAmount wage rate) else none

def transferWorkerAmount (firstPayrollDay currentDay wage : Nat) (rate : Rate) :
    Option (Nat × Nat) :=
  if firstPayrollDay ≤ currentDay then some (exactAmount wage rate) else none

theorem contributionStartBoundaries (month day wage : Nat) (rate : Rate) :
    newWorkerAmount month month wage rate = none ∧
    transferWorkerAmount day day wage rate = some (exactAmount wage rate) := by
  simp [newWorkerAmount, transferWorkerAmount]

example : newWorkerAmount 5 6 4000 ⟨8, 100, by decide⟩ = some (32000, 100) := by decide
example : newWorkerAmount 5 5 4000 ⟨8, 100, by decide⟩ = none := by decide
example : transferWorkerAmount 20 20 6000 ⟨8, 100, by decide⟩ = some (48000, 100) := by decide
example : transferWorkerAmount 20 19 6000 ⟨8, 100, by decide⟩ = none := by decide

/- 原文
第四十条　违反本条例的规定，采取伪造凭证等欺骗手段提取住房公积金的，由市管理中心追回。
-/

/- 市管理中心追回欺骗提取的住房公积金。违反本条例并通过伪造凭证等欺骗手段实际提取住房公积金的，由市管理中心追回。 -/
def cityCenterRecovery (violatesRegulation fraudulentMeans actualWithdrawal : Bool) : Bool :=
  violatesRegulation && fraudulentMeans && actualWithdrawal

theorem recoveryRequiresWithdrawal (violation fraud : Bool) :
    cityCenterRecovery violation fraud false = false := by
  simp [cityCenterRecovery]

example : cityCenterRecovery true true true = true := by decide
example : cityCenterRecovery true false true = false := by decide
example : cityCenterRecovery true true false = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市住房公积金管理条例».Extra16
