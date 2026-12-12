import Std

/- 《甘南藏族自治州城镇供热用热条例》
甘南藏族自治州人民代表大会常务委员会 · 索引公布日 2021-08-25，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
-/

namespace LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州城镇供热用热条例»

/- 原文
第十条　合作市、碌曲县、玛曲县、夏河县供热期为八个月，临潭县、卓尼县供热期为七个月，迭部县供热期为六个半月，舟曲县供热期为五个月。县（市）人民政府可以根据当地气象情况调整供热期起止时间，并向社会公布。
-/

/- 各县市的法定供热期。按行政区域区分供热期，以半个月为计量单位，模型反映条文列出的供热期。 -/
inductive HeatingCounty where
  | hezuo | luqu | maqu | xiahe | lintan | zhuoni | diebu | zhouqu

def heatingPeriodHalfMonths : HeatingCounty → Nat
  | .hezuo | .luqu | .maqu | .xiahe => 16
  | .lintan | .zhuoni => 14
  | .diebu => 13
  | .zhouqu => 10

theorem diebu_three_half_months_longer :
    heatingPeriodHalfMonths .diebu = heatingPeriodHalfMonths .zhouqu + 3 := by
  decide

example : heatingPeriodHalfMonths .lintan = 14 := by decide
example : heatingPeriodHalfMonths .xiahe ≠ 14 := by decide

/- 原文
第二十条　具备分户条件的热用户在不影响其他热用户正常用热的情况下，可申请停止整个供热期用热，但应在供热期开始前三十日向供热单位以书面形式提出，并与供热单位签订停止用热协议。申请停暖的热用户，应当交付基本热费。
热用户申请停止集中供热后又私自接通供热设施用热的，供热单位按全额追缴热费；未办理停止集中供热手续自行停止用热的，供热单位不予减免热费。
-/

/- 停止整个供热期用热的书面申请与协议。具备分户条件、不影响其他用户正常用热的，在供热期开始前三十日书面申请并签订停止用热协议。 -/
def suspensionRequirementsMet (separate otherUsersUnaffected written agreement : Bool)
    (daysBeforeSeason : Nat) : Prop :=
  separate = true ∧ otherUsersUnaffected = true ∧ written = true ∧ agreement = true ∧
    30 ≤ daysBeforeSeason

theorem late_application_fails (separate unaffected written agreement : Bool)
    (days : Nat) (late : days < 30) :
    ¬ suspensionRequirementsMet separate unaffected written agreement days := by
  intro met
  exact Nat.not_le_of_lt late met.2.2.2.2

example : suspensionRequirementsMet true true true true 30 := by
  unfold suspensionRequirementsMet
  decide
example : ¬ suspensionRequirementsMet true false true true 31 := by
  unfold suspensionRequirementsMet
  decide

end LocalLaw.«甘肃省».«甘南藏族自治州».«甘南藏族自治州城镇供热用热条例»
