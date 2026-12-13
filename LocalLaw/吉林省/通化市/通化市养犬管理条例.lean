import Std

/- 《通化市养犬管理条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
-/

namespace LocalLaw.«吉林省».«通化市».«通化市养犬管理条例»

/- 原文
第十六条　本市市区、各县（市）人民政府所在地城区每户饲养犬只不得超过两只。
本市市区、各县（市）人民政府所在地城区禁止饲养、经营列入禁养犬名录的犬只。禁养犬名录由市农业农村主管部门会同市城市管理行政执法部门、公安机关确定，并向社会公布。
-/

/- 第一款户均限养数量。本市市区和县（市）政府所在地城区，每户限养两只 -/
def exceedsDogLimit (inRegulatedUrbanArea : Bool) (dogCount : Nat) : Bool :=
  inRegulatedUrbanArea && decide (2 < dogCount)

theorem urban_limit_violated_above_two (dogCount : Nat) :
    exceedsDogLimit true dogCount = true ↔ 2 < dogCount := by
  simp [exceedsDogLimit]

example : exceedsDogLimit true 3 = true := by decide
example : exceedsDogLimit true 2 = false := by decide
example : exceedsDogLimit false 3 = false := by decide

/- 原文
第三十一条　违反本条例第十六条第一款规定，超过限养数量饲养犬只的，由城市管理行政执法部门责令限期改正；逾期不改正的，由公安机关配合城市管理行政执法部门没收犬只，每超养一只并处五百元罚款。
违反本条例第十六条第二款规定，在本市市区、各县（市）人民政府所在地城区饲养、经营列入禁养犬名录犬只的，由城市管理行政执法部门责令限期改正；逾期不改正的，由公安机关配合城市管理行政执法部门没收犬只，并处五百元罚款，三年内不予办理养犬登记。
-/

/- 第一款超限饲养的罚款。超过限养数量先责令限期改正，逾期不改正时每超养一只并罚五百元 -/
def overLimitFine (inRegulatedUrbanArea overdueWithoutCorrection : Bool)
    (dogCount : Nat) : Option Nat :=
  if exceedsDogLimit inRegulatedUrbanArea dogCount && overdueWithoutCorrection then
    some ((dogCount - 2) * 500)
  else none

theorem over_limit_fine_after_deadline (dogCount : Nat) :
    overLimitFine true true dogCount = some ((dogCount - 2) * 500) ↔ 2 < dogCount := by
  by_cases h : 2 < dogCount <;> simp [overLimitFine, exceedsDogLimit, h]

example : overLimitFine true true 4 = some 1000 := by decide
example : overLimitFine true false 4 = none := by decide
example : overLimitFine true true 2 = none := by decide

end LocalLaw.«吉林省».«通化市».«通化市养犬管理条例»


/- 《通化市养犬管理条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
-/

namespace LocalLaw.«吉林省».«通化市».«通化市养犬管理条例».Extra12

/- 原文
第十二条　养犬登记有效期为登记日至犬只狂犬病免疫有效期届满日。养犬人应当于养犬登记有效期届满前，凭养犬登记证和犬只狂犬病免疫证明向城市管理行政执法部门申请办理延续登记。
-/

/- 登记有效期与延续登记申请。养犬登记有效期起于登记日，止于免疫有效期届满日。养犬人在登记有效期届满前，持两种凭证向城市管理行政执法部门申请。免疫有效期届满日取自凭证。 -/
def registrationValid (registered expiration day : Nat) : Bool :=
  decide (registered ≤ day ∧ day ≤ expiration)

def renewalApplication (expiration day : Nat)
    (registrationCertificate immunityCertificate cityEnforcementDepartment : Bool) : Bool :=
  decide (day < expiration) && registrationCertificate && immunityCertificate &&
    cityEnforcementDepartment

theorem registrationEndBoundary (registered expiration : Nat) (h : registered ≤ expiration) :
    registrationValid registered expiration expiration = true ∧
    renewalApplication expiration expiration true true true = false := by
  simp [registrationValid, renewalApplication, h]

example : registrationValid 3 9 3 = true := by decide
example : registrationValid 3 9 10 = false := by decide
example : renewalApplication 9 8 true true true = true := by decide
example : renewalApplication 9 8 true false true = false := by decide
example : renewalApplication 9 9 true true true = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市养犬管理条例».Extra12
