import Std

/-
《株洲市城市养犬管理条例》 · 2020-12-08公布，自2021-05-01施行
https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市城市养犬管理条例»

/- 原文 · 节选
第七条 养犬人或者犬只管理人携犬出户后应当遵守下列规范：
（一）用两米以下的犬绳牵领犬只。不得以犬只不咬人等为由放任犬只近距离接触他人。在楼道、电梯以及其他拥挤场合收紧犬绳贴身携犬或者怀抱犬只。
-/

-- 按毫米计量。仅形式化第一项的犬绳长度要求，“以下”含本数。
def meetsLeashLength (lengthMm : Nat) : Prop := lengthMm ≤ 2000

theorem leashOverLimit (lengthMm : Nat) (h : 2000 < lengthMm) :
    ¬ meetsLeashLength lengthMm := by
  exact Nat.not_le_of_gt h

example : meetsLeashLength 1999 := by
  unfold meetsLeashLength
  decide
example : meetsLeashLength 2000 := by
  unfold meetsLeashLength
  decide
example : ¬ meetsLeashLength 2001 := by
  exact leashOverLimit 2001 (by decide)

end LocalLaw.«湖南省».«株洲市».«株洲市城市养犬管理条例»
