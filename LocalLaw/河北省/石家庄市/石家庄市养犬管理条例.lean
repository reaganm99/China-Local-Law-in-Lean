import Std

/- 《石家庄市养犬管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2022-04-03，施行日 2022-06-15
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市养犬管理条例»

/- 原文
第七条　任何单位和个人有权对违反本条例的行为进行劝阻、举报和投诉。
相关部门应当公布举报、投诉方式，及时登记和处理举报、投诉信息，并为举报人、投诉人保密。
-/

/- 举报和投诉的登记处理与保密。相关部门应及时登记处理违反条例的举报和投诉并为举报人和投诉人保密 -/
inductive PublicAction where
  | dissuasion
  | report
  | complaint

def requiredFollowup : PublicAction → Bool × Bool × Bool
  | .dissuasion => (false, false, false)
  | .report | .complaint => (true, true, true)

theorem report_and_complaint_require_followup (action : PublicAction)
    (submitted : action = .report ∨ action = .complaint) :
    requiredFollowup action = (true, true, true) := by
  rcases submitted with h | h
  · simp [h, requiredFollowup]
  · simp [h, requiredFollowup]

example : requiredFollowup .complaint = (true, true, true) := by decide
example : requiredFollowup .dissuasion = (false, false, false) := by decide

/- 原文
第五十条　盲人、肢体重残人士携带的导盲犬、扶助犬，不受本条例关于禁养犬、禁止携带犬只进入有关场所和乘坐公共交通工具的限制。
-/

/- 导盲犬和扶助犬的例外。盲人携带导盲犬或肢体重残人士携带扶助犬时免受禁养犬、场所进入及公共交通三类限制 -/
inductive DogRestriction where
  | prohibitedDog
  | premises
  | publicTransport

def assistanceDogExempt (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (_restriction : DogRestriction) : Bool :=
  (blind && guideDog) || (severePhysicalDisability && assistanceDog)

theorem qualified_pair_exempt_from_all_three
    (blind guideDog severePhysicalDisability assistanceDog : Bool)
    (paired : (blind = true ∧ guideDog = true) ∨
      (severePhysicalDisability = true ∧ assistanceDog = true))
    (restriction : DogRestriction) :
    assistanceDogExempt blind guideDog severePhysicalDisability assistanceDog restriction = true := by
  rcases paired with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · simp [assistanceDogExempt, h₁, h₂]
  · simp [assistanceDogExempt, h₁, h₂]

example : assistanceDogExempt false false true true .publicTransport = true := by decide
example : assistanceDogExempt true false false true .premises = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市养犬管理条例»
