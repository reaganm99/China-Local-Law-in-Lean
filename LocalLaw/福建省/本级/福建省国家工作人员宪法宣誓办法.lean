import Std

/- 《福建省国家工作人员宪法宣誓办法》
福建省人民代表大会常务委员会 · 施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
-/

namespace LocalLaw.«福建省».«本级».«福建省国家工作人员宪法宣誓办法»

/- 原文
第二条　本省各级人民代表大会及县级以上人民代表大会常务委员会选举或者任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 就职时的公开宪法宣誓。按机关类别、任职方式及人大常委会层级确定条文适用范围。 -/
inductive SelectingBody where
  | congress
  | standingCommittee (atLeastCounty : Bool)
  | government
  | supervisionCommission
  | court
  | procuratorate
  | other

inductive SelectionMethod where
  | election
  | appointment

def coveredSelection (body : SelectingBody) (method : SelectionMethod) : Bool :=
  match body, method with
  | .congress, _ => true
  | .standingCommittee atLeastCounty, _ => atLeastCounty
  | .government, .appointment
  | .supervisionCommission, .appointment
  | .court, .appointment
  | .procuratorate, .appointment => true
  | _, _ => false

def publicOathRequired (body : SelectingBody) (method : SelectionMethod)
    (isStateFunctionary atInauguration : Bool) : Bool :=
  coveredSelection body method && isStateFunctionary && atInauguration

theorem standingCommitteeOathAtInauguration (method : SelectionMethod) :
    publicOathRequired (.standingCommittee true) method true true = true := by
  cases method <;> rfl

example : publicOathRequired .court .appointment true true = true := rfl
example : publicOathRequired .court .election true true = false := rfl
example : publicOathRequired (.standingCommittee false) .election true true = false := rfl
example : publicOathRequired .congress .election true false = false := rfl

end LocalLaw.«福建省».«本级».«福建省国家工作人员宪法宣誓办法»
