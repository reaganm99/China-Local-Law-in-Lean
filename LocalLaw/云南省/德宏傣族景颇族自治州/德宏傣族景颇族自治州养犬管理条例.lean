import Std

/- 《德宏傣族景颇族自治州养犬管理条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州养犬管理条例»

/- 原文
第八条　严格管理区内单位和个人养犬的，应当符合下列条件：
（一）养犬单位为依法成立的法人或者非法人组织；
（二）养犬个人有完全民事行为能力；
（三）有固定的场所或者居所；
（四）符合法律、法规规定的其他条件。
-/

/- 严格管理区内单位和个人养犬条件。按养犬主体分别核验主体资格，并核验固定场所或居所及其他法定条件。 -/
inductive KeeperKind where
  | organization
  | individual

def article8Eligible (kind : KeeperKind) (lawfullyEstablished fullCapacity fixedPlace otherConditions : Bool) : Bool :=
  (match kind with
   | .organization => lawfullyEstablished
   | .individual => fullCapacity) && fixedPlace && otherConditions

theorem article8_without_fixed_place_ineligible (kind : KeeperKind) (established capacity other : Bool) :
    article8Eligible kind established capacity false other = false := by
  cases kind <;> simp [article8Eligible]

example : article8Eligible .organization true false true true = true := by decide
example : article8Eligible .individual true false true true = false := by decide

/- 原文
第十一条　养犬地点变更或者饲养的犬只死亡、失踪、转让、赠与他人的，养犬人应当自养犬地点变更或者饲养的犬只死亡、失踪、转让、赠与他人之日起15日内办理养犬变更登记或者注销登记。
养犬人放弃饲养犬只的，应当将犬只送交犬只留检收容场所，并到公安机关办理注销登记。
-/

/- 养犬登记变更或注销的十五日办理期限。养犬地点变更或犬只死亡、失踪、转让、赠与时，以事件发生后的日数核对办理期限。 -/
inductive RegistrationEvent where
  | relocation
  | death
  | disappearance
  | transfer
  | gift
  | other
  deriving DecidableEq

def article11OnTime (event : RegistrationEvent) (elapsedDays : Nat) : Prop :=
  event ≠ .other ∧ elapsedDays ≤ 15

theorem article11_late_after_fifteen_days (event : RegistrationEvent) (elapsedDays : Nat)
    (late : 15 < elapsedDays) : ¬ article11OnTime event elapsedDays := by
  intro timely
  exact Nat.not_lt_of_ge timely.2 late

example : article11OnTime .gift 15 := by unfold article11OnTime; decide
example : ¬ article11OnTime .relocation 16 := by unfold article11OnTime; decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州养犬管理条例»


/- 《德宏傣族景颇族自治州养犬管理条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州养犬管理条例».Extra12

/- 原文
第十二条　养犬登记证、免疫证明及犬牌损坏、遗失的，养犬人应当自损坏、遗失之日起15日内申请补办。禁止转借、冒用、伪造、变造、买卖养犬登记证、免疫证、犬牌。
-/

/- 证牌损坏或遗失后的补办。养犬人须于登记证、免疫证明及犬牌损坏或遗失起十五日内申请补办 -/
def dogCredentialReplacementTimely (keeper damagedOrLost coveredCredential : Bool) (days : Nat) : Bool :=
  keeper && damagedOrLost && coveredCredential && decide (days ≤ 15)

theorem dogCredentialReplacementDeadline :
    dogCredentialReplacementTimely true true true 15 = true ∧
    dogCredentialReplacementTimely true true true 16 = false := by decide

example : dogCredentialReplacementTimely true true true 1 = true := by decide
example : dogCredentialReplacementTimely true true false 1 = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州养犬管理条例».Extra12
