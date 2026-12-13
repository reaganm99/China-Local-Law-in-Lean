import Std

/-
《六安市养犬管理条例》 · 国家库镜像公布日 2021-12-02，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
-/

namespace LocalLaw.«安徽省».«六安市».«外地犬只登记»

/- 原文 · 第十四条
第十四条　禁止携带禁养犬进入重点管理区。
携带未在本市登记的犬只进入重点管理区的，应当持动物诊疗机构出具的免疫证明，遵守重点管理区的养犬管理规定；犬只连续逗留三个月以上的，应当按照本条例规定办理养犬登记。
-/

-- 逗留时长以连续届满的月数输入，仅判断第二款的登记义务。
def registrationRequired (locallyRegistered inKeyArea : Bool) (completedMonths : Nat) : Prop :=
  locallyRegistered = false ∧ inKeyArea = true ∧ 3 ≤ completedMonths

theorem registrationThreshold {completedMonths : Nat} :
    registrationRequired false true completedMonths ↔ 3 ≤ completedMonths := by
  simp [registrationRequired]

example : registrationRequired false true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false true 2 := by unfold registrationRequired; decide
example : ¬ registrationRequired true true 3 := by unfold registrationRequired; decide
example : ¬ registrationRequired false false 3 := by unfold registrationRequired; decide

end LocalLaw.«安徽省».«六安市».«外地犬只登记»


/- 《六安市养犬管理条例》
六安市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
-/

namespace LocalLaw.«安徽省».«六安市».«六安市养犬管理条例».Extra20

/- 原文
第二十条　犬只繁殖致使超过限养数量、养犬人放弃饲养或者不符合条件无法办理养犬登记的犬只，养犬人应当通过送养等方式合理处置。
-/

/- 全条。繁殖导致超过限养数量、养犬人放弃饲养、或因不符合条件而无法办理登记时，养犬人应当以送养等方式合理处置犬只。 -/
def article20MustArrangeReasonablePlacement
    (breedingExceedsLimit keeperGivesUp cannotRegisterDueToIneligibility : Bool) : Bool :=
  breedingExceedsLimit || keeperGivesUp || cannotRegisterDueToIneligibility

inductive PlacementMethod where
  | rehoming | otherReasonable | unreasonable

def article20ReasonableMethod : PlacementMethod → Bool
  | .rehoming | .otherReasonable => true
  | .unreasonable => false

theorem eachTriggerRequiresReasonablePlacement :
    article20MustArrangeReasonablePlacement true false false = true ∧
    article20MustArrangeReasonablePlacement false true false = true ∧
    article20MustArrangeReasonablePlacement false false true = true :=
  ⟨rfl, rfl, rfl⟩

example : article20MustArrangeReasonablePlacement true true false = true := rfl
example : article20MustArrangeReasonablePlacement false false false = false := rfl
example : article20ReasonableMethod .rehoming = true := rfl
example : article20ReasonableMethod .unreasonable = false := rfl

end LocalLaw.«安徽省».«六安市».«六安市养犬管理条例».Extra20
