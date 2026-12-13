import Std

/- 《福州市城市供水管理办法》
福州市人民代表大会常务委员会 · 索引公布日 2011-07-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
-/

namespace LocalLaw.«福建省».«福州市».«福州市城市供水管理办法»

/- 原文
第十九条　工业用水要采取循环用水、一水多用、废水处理综合利用等节约用水措施，不断提高工业用水的重复利用率。
-/

/- 工业用水节约与回用义务。工业用水应采取条列循环复用综合利用等节水措施 -/
def industrialWaterSavingMeasures (industrialWaterUse waterRecirculation sequentialReuse treatedWastewaterReuse : Bool) : Bool :=
  industrialWaterUse && (waterRecirculation || sequentialReuse || treatedWastewaterReuse)

theorem industrialWaterSavingMeasuresBoundary :
    industrialWaterSavingMeasures true true true true = true ∧ industrialWaterSavingMeasures false true true true = false := by decide

example : industrialWaterSavingMeasures true true true true = true := by decide
example : industrialWaterSavingMeasures false true true true = false := by decide

end LocalLaw.«福建省».«福州市».«福州市城市供水管理办法»
