import Std

/-!
《大连市供热用热条例》 · 2024年8月23日大连市人大常委会通过修改决定，9月24日辽宁省人大常委会批准，第三次修正
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8

仅比较无特殊合同约定的居民用户，假定处在供热用热期内。
输入为以十分之一摄氏度表示的某次室温读数。单次达标不能推导全天达标，未达标也不直接推导退费。
-/

namespace LocalLaw.«辽宁省».«大连市».«供热用热»

/- 原文 · 第二十三条（全文）
第二十三条　供热用热期自当年十一月五日至次年四月五日。遇到异常低温天气，市人民政府可以根据气象变化情况，决定提前供热或者延长供热时间，并给予供热单位相应补偿。
供热用热期全天室内温度，居民用户卧室、客厅不得低于十八摄氏度，其他有用热设施的房间不得低于十六摄氏度；非居民用户（不含工业建筑）不得低于十六摄氏度。
对供热用热期限、温度有特殊要求的，由供热用热双方在合同中约定。
-/
inductive Room where
  | bedroom | livingRoom | otherHeated

def minimum : Room → Int
  | .bedroom | .livingRoom => 180
  | .otherHeated => 160

def meets (room : Room) (tenths : Int) : Prop :=
  minimum room ≤ tenths

theorem other_only_iff (t : Int) :
    (meets .otherHeated t ∧ ¬ meets .bedroom t ∧ ¬ meets .livingRoom t) ↔
      160 ≤ t ∧ t < 180 := by
  simp [meets, minimum]

example : ¬ meets .otherHeated 159 ∧ meets .otherHeated 160 := by
  simp [meets, minimum]
example : ¬ meets .bedroom 179 ∧ meets .livingRoom 180 := by
  simp [meets, minimum]

end LocalLaw.«辽宁省».«大连市».«供热用热»
