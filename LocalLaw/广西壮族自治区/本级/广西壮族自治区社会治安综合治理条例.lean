import Std

/- 《广西壮族自治区社会治安综合治理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-11-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会治安综合治理条例»

/- 原文
第二十八条　各级行政机关在处理土地、山林、水利纠纷以及其他行政争议过程中应当加强调解、和解工作，把矛盾纠纷化解在行政程序中。
-/

/- 行政争议处理中的调解与和解。各级行政机关处理土地、山林、水利纠纷以及其他行政争议时，应当加强调解、和解工作。 -/
inductive DisputeKind where
  | land | forest | water | otherAdministrative | outsideScope

def administrativeConciliationDuty (administrativeAgency : Bool) (kind : DisputeKind) : Bool :=
  administrativeAgency && match kind with
  | .land | .forest | .water | .otherAdministrative => true
  | .outsideScope => false

theorem otherAdministrativeDisputesAreCovered (agency : Bool) :
    administrativeConciliationDuty agency .otherAdministrative =
      administrativeConciliationDuty agency .land := by
  cases agency <;> rfl

example : administrativeConciliationDuty true .water = true := rfl
example : administrativeConciliationDuty true .outsideScope = false := rfl
example : administrativeConciliationDuty false .forest = false := rfl

/- 原文
第三十七条　县级以上人民政府应当将社会治安综合治理工作经费列入本级财政预算，确保社会治安综合治理工作的必要经费开支。
-/

/- 县级以上政府的本级财政预算与必要经费。县级以上政府应当将工作经费列入本级财政预算，并确保必要经费开支。 -/
def meetsFundingRequirements (countyOrAbove includedInOwnBudget necessarySpendingEnsured : Bool) : Bool :=
  !countyOrAbove || (includedInOwnBudget && necessarySpendingEnsured)

theorem budgetEntryAloneIsInsufficient :
    meetsFundingRequirements true true false = false := rfl

example : meetsFundingRequirements true true true = true := rfl
example : meetsFundingRequirements true false true = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会治安综合治理条例»
