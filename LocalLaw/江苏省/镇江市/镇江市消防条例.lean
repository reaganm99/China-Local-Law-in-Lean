import Std

/- 《镇江市消防条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2025-12-09
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市消防条例»

/- 原文
第十条　本条例第九条第一款规定之外的消防安全重点单位和城乡居民社区，应当按照规定配备必要的消防器材，建立微型消防站。
微型消防站负责开展防火检查巡查、消防宣传、初起火灾扑救等工作，每季度至少开展一次消防演练。
-/

/- 第二款季度演练次数。微型消防站每季度至少开展一次消防演练。 -/
def quarterlyDrillsMeetMinimum (drillCount : Nat) : Prop :=
  1 ≤ drillCount

theorem quarterlyDrillMinimum (extraDrills : Nat) :
    quarterlyDrillsMeetMinimum (extraDrills + 1) := by
  unfold quarterlyDrillsMeetMinimum
  omega

example : quarterlyDrillsMeetMinimum 1 := by
  unfold quarterlyDrillsMeetMinimum
  decide

example : ¬ quarterlyDrillsMeetMinimum 0 := by
  unfold quarterlyDrillsMeetMinimum
  decide

/- 原文
第四十一条　学校、幼儿园应当至少确定一名专（兼）职消防辅导员，每学期至少开设两个课时的消防安全课程，至少组织开展一次消防演练。
-/

/- 学校和幼儿园的人员与学期教学下限。学校、幼儿园至少确定一名消防辅导员，每学期至少开设两课时消防安全课程并开展一次消防演练。 -/
def schoolTermMeetsMinimums (advisers classHours drills : Nat) : Prop :=
  1 ≤ advisers ∧ 2 ≤ classHours ∧ 1 ≤ drills

theorem schoolTermWithoutDrillFails (advisers classHours : Nat) :
    ¬ schoolTermMeetsMinimums advisers classHours 0 := by
  intro meets
  have drillMinimum : 1 ≤ (0 : Nat) := meets.2.2
  omega

example : schoolTermMeetsMinimums 1 2 1 := by
  unfold schoolTermMeetsMinimums
  decide

example : ¬ schoolTermMeetsMinimums 2 1 1 := by
  unfold schoolTermMeetsMinimums
  decide

end LocalLaw.«江苏省».«镇江市».«镇江市消防条例»
