import Std

/-!
《常州市租赁住房安全管理条例》 · 2022年8月31日通过，2022年9月29日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191651.shtml

第14条第二、三款　按间出租的住房每人使用面积至少 6 平方米，每间通常不超过 2 人。法定赡养、扶养、抚养关系及医疗护理等特殊情况可例外。

输入为单间已扣除厨房、卫生间、阳台、储藏室等非居住空间的面积，单位为平方厘米。
人数例外由外部核定。把例外限定于第三款的人数限制，仍独立检查第二款。
-/

namespace LocalLaw.«江苏省».«常州市».«租赁住房»

/- 原文 · 第十四条（全文）
第十四条　出租人应当为承租人提供必要的居住空间。
住房按间出租的，每间房间内人均使用面积不得低于六平方米，厨房、卫生间、阳台、储藏室以及其他非居住空间的使用面积不计入其中。
住房按间出租的，每间房间内居住人数不得超过两人，但具有法定赡养、扶养、抚养关系以及医疗护理等特殊情况的除外。
-/
def meets (areaCm2 occupants : Nat) (exceptional : Bool) : Prop :=
  0 < occupants ∧ 60000 * occupants ≤ areaCm2 ∧
    (occupants ≤ 2 ∨ exceptional = true)

theorem large_room_iff (areaCm2 occupants : Nat) (exceptional : Bool)
    (h : 2 < occupants) :
    meets areaCm2 occupants exceptional ↔
      exceptional = true ∧ 60000 * occupants ≤ areaCm2 := by
  unfold meets
  cases exceptional <;> simp <;> omega

example : meets 120000 2 false := by unfold meets; decide
example : ¬ meets 180000 3 false := by unfold meets; decide
example : meets 180000 3 true ∧ ¬ meets 179999 3 true := by unfold meets; decide

end LocalLaw.«江苏省».«常州市».«租赁住房»
