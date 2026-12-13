import Std

/- 《宣城市养犬管理条例》
宣城市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市养犬管理条例»

/- 原文
第九条　任何单位和个人有权对违法养犬行为进行劝阻，并可以通过12345、110电话和数字城管等渠道投诉、举报，相关部门应当及时处理，并告知处理结果。
-/

/- 第九条后半句。有关部门对违法养犬投诉、举报应及时处理并告知处理结果 -/
def reportHandlingCompliant (complaint report timely notified : Bool) : Prop :=
  (complaint = true ∨ report = true) → timely = true ∧ notified = true

theorem reportNeedsTimelyHandlingAndNotice (complaint report timely notified : Bool)
    (h : reportHandlingCompliant complaint report timely notified)
    (trigger : complaint = true ∨ report = true) :
    timely = true ∧ notified = true :=
  h trigger

example : reportHandlingCompliant false true true true := by
  unfold reportHandlingCompliant
  decide

example : ¬ reportHandlingCompliant true false true false := by
  unfold reportHandlingCompliant
  decide

/- 原文
第十条　个人养犬的，每户限养一只。
禁止饲养烈性犬、大型犬，单位因文物保护、重要仓储护卫等确需饲养的除外。
烈性犬、大型犬名录由市公安机关会同市农业农村部门确定，并向社会公布。
-/

/- 第十条第一款。个人养犬每户限一只 -/
def householdDogLimitCompliant (personalKeeping : Bool) (dogCount : Nat) : Prop :=
  personalKeeping = true → dogCount ≤ 1

theorem twoDogsExceedPersonalHouseholdLimit (dogCount : Nat)
    (h : 2 ≤ dogCount) : ¬ householdDogLimitCompliant true dogCount := by
  intro compliant
  have limit := compliant rfl
  omega

example : householdDogLimitCompliant true 1 := by
  unfold householdDogLimitCompliant
  decide

example : ¬ householdDogLimitCompliant true 2 := by
  unfold householdDogLimitCompliant
  decide

end LocalLaw.«安徽省».«宣城市».«宣城市养犬管理条例»


/- 《宣城市养犬管理条例》
宣城市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市养犬管理条例».Extra12

/- 原文
第十二条　养犬依法实行狂犬病免疫制度，狂犬病疫苗接种费用由养犬人承担。
-/

/- 费用承担句。养犬人承担所养犬只的狂犬病疫苗接种费用 -/
inductive DogRelatedCost where
  | rabiesVaccination
  | other
  deriving DecidableEq

def bearsFeeUnderArticle12 (isDogKeeper : Bool) (cost : DogRelatedCost) : Bool :=
  isDogKeeper && decide (cost = .rabiesVaccination)

theorem dogKeeperPaysRabiesVaccinationFee :
    bearsFeeUnderArticle12 true .rabiesVaccination = true := by decide

example : bearsFeeUnderArticle12 true .rabiesVaccination = true := by decide
example : bearsFeeUnderArticle12 false .rabiesVaccination = false := by decide
example : bearsFeeUnderArticle12 true .other = false := by decide

end LocalLaw.«安徽省».«宣城市».«宣城市养犬管理条例».Extra12
