import Std

/- 《大同市文瀛湖保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2018-12-03，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
-/

namespace LocalLaw.«山西省».«大同市».«大同市文瀛湖保护条例»

/- 原文
第七条　文瀛湖水质按照国家《地表水环境质量标准》（GB3838－2002）规定的Ⅳ类水标准保护。
文瀛湖最高蓄水位为1049.9米（黄海高程，下同），最低蓄水位1048. 3米。
-/

/- 第二款蓄水位。以分米表示黄海高程，最低10483分米，最高10499分米 -/
def minimumStorageLevelDm : Nat := 10483
def maximumStorageLevelDm : Nat := 10499

def withinStorageLevels (levelDm : Nat) : Bool :=
  decide (minimumStorageLevelDm ≤ levelDm ∧ levelDm ≤ maximumStorageLevelDm)

theorem storageRangeSpan : maximumStorageLevelDm - minimumStorageLevelDm = 16 := by decide

example : withinStorageLevels 10483 = true := by decide
example : withinStorageLevels 10500 = false := by decide

/- 原文
第十四条　文瀛湖外围滨湖建筑高度控制圈层以文瀛湖景区边界为起点，按下列规定确定：
（一）第一圈层宽度二百米，控制高度二十米；
（二）第二圈层宽度三百米，控制高度六十米；
（三）第三圈层宽度五百米，控制高度一百米。
-/

/- 三个滨湖建筑高度控制圈层。从景区边界起依次设宽200米、300米、500米的圈层，各自控制高度为20米、60米、100米 -/
inductive LakesideRing where
  | first | second | third

def ringOuterDistance : LakesideRing → Nat
  | .first => 200
  | .second => 200 + 300
  | .third => 200 + 300 + 500

def ringHeightLimit : LakesideRing → Nat
  | .first => 20
  | .second => 60
  | .third => 100

def meetsRingHeight (ring : LakesideRing) (height : Nat) : Bool :=
  decide (height ≤ ringHeightLimit ring)

theorem secondRingDimensions :
    ringOuterDistance .second = 500 ∧ ringHeightLimit .second = 60 := by decide

example : meetsRingHeight .second 60 = true := by decide
example : meetsRingHeight .second 61 = false := by decide

end LocalLaw.«山西省».«大同市».«大同市文瀛湖保护条例»
