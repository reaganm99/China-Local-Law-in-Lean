import Std

/- 《秦皇岛市养犬管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的饲养、经营、服务以及相关管理活动适用本条例。
军用犬、警用犬等特种犬，教学、科研用犬，动物园、专业表演团体等饲养的特定用途犬只的管理，按照国家有关规定执行。
盲人饲养导盲犬、肢体重残人士饲养扶助犬的，不受本条例关于不得饲养大型犬、禁止携犬进入公共场所和禁止携犬出户时间的限制。
-/

/- 第三款辅助犬例外。分别匹配盲人与导盲犬、肢体重残人士与扶助犬的饲养情形 -/
def qualifyingAssistanceDog (blind guideDog severelyPhysicallyDisabled supportDog : Bool) : Bool :=
  (blind && guideDog) || (severelyPhysicallyDisabled && supportDog)

def listedRestrictionsApply (blind guideDog severelyPhysicallyDisabled supportDog : Bool) : Bool :=
  !(qualifyingAssistanceDog blind guideDog severelyPhysicallyDisabled supportDog)

theorem assistanceDogExemptions (blind guideDog disabled supportDog : Bool) :
    listedRestrictionsApply blind guideDog disabled supportDog = false ↔
      (blind = true ∧ guideDog = true) ∨ (disabled = true ∧ supportDog = true) := by
  cases blind <;> cases guideDog <;> cases disabled <;> cases supportDog <;> decide

example : listedRestrictionsApply true true false false = false := by decide
example : listedRestrictionsApply false false true true = false := by decide
example : listedRestrictionsApply true false false true = true := by decide

/- 原文
第四十二条　养犬人违反本条例规定，受到两次以上行政处罚的，记入个人信用记录；养犬人受到三次以上行政处罚的，由公安机关没收犬只，五年内不得养犬。
-/

/- 违反本条例受到行政处罚的次数。两次以上记入信用记录，三次以上触发没收及五年禁养 -/
def creditRecordRequired (penalties : Nat) : Prop := 2 ≤ penalties

def confiscationAndFiveYearBanRequired (penalties : Nat) : Prop := 3 ≤ penalties

theorem confiscationAlsoTriggersCreditRecord (penalties : Nat)
    (h : confiscationAndFiveYearBanRequired penalties) : creditRecordRequired penalties := by
  unfold confiscationAndFiveYearBanRequired at h
  unfold creditRecordRequired
  exact Nat.le_trans (by decide : 2 ≤ 3) h

example : creditRecordRequired 2 ∧ ¬ confiscationAndFiveYearBanRequired 2 := by
  unfold creditRecordRequired confiscationAndFiveYearBanRequired
  decide
example : confiscationAndFiveYearBanRequired 3 := by
  unfold confiscationAndFiveYearBanRequired
  decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市养犬管理条例»
