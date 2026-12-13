import Std

/- 《忻州市有机旱作农业发展促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市有机旱作农业发展促进条例»

/- 原文
第十三条　市、县(市、区)人民政府及其相关部门应当推进绿色循环发展，构建农作物上下游互逆的循环链;推进化肥、农药减量增效，推广病虫草害绿色防控，推广水肥一体化技术。
-/

/- 绿色循环发展职责。将所列工作分别建模。 -/
def greenWork (cycle reduction prevention waterFertilizer : Bool) : Bool :=
  cycle && reduction && prevention && waterFertilizer

theorem greenWorkRequiresWaterFertilizer (cycle reduction prevention waterFertilizer : Bool)
    (h : greenWork cycle reduction prevention waterFertilizer = true) :
    waterFertilizer = true := by
  cases waterFertilizer <;> simp_all [greenWork]

example : greenWork true true true true = true := by decide
example : greenWork true true false true = false := by decide

/- 原文
第二十一条　市、县(市、区)人民政府应当引进专业人才，培育实用技能型人才，培训新型职业农民，为有机旱作农业高质量发展提供人才支撑。
-/

/- 人才支撑工作。分别记录引进、培育和培训三项工作。 -/
def talentWork (recruit cultivate train : Bool) : Bool :=
  recruit && cultivate && train

theorem trainingAndCultivationAloneIncomplete (cultivate train : Bool) :
    talentWork false cultivate train = false := by
  simp [talentWork]

example : talentWork true true true = true := by decide
example : talentWork true false true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市有机旱作农业发展促进条例»
