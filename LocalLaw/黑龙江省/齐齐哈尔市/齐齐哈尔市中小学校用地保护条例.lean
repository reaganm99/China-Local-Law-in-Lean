import Std

/- 《齐齐哈尔市中小学校用地保护条例》
齐齐哈尔市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612818aabe5969
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市中小学校用地保护条例»

/- 原文
第六条　县级以上人民政府在开发新区时，应当按照下列国家规定标准配套规划和建设与新区人口相适应的中小学校：
（一）每2万人口区域内设立36个班级规模的中学一所；每1万人口区域内设立24个班级规模的小学一所。
（二）小学生均用地高于17平方米；中学生均用地高于22平方米。
上述标准可以按照国家的有关规定和情况的变化，由市人民政府适时做出调整。
-/

/- 新区配套学校的条文基准。条文列出中学和小学配套学校的人口与班级规模，并规定小学生均用地高于17平方米，中学生均用地高于22平方米。 -/
inductive SchoolStage where
  | primary | middle

def schoolProvisionBaseline : SchoolStage → Nat × Nat
  | .primary => (10000, 24)
  | .middle => (20000, 36)

def exceedsLandAreaBaseline (stage : SchoolStage) (squareMetresPerStudent : Rat) : Bool :=
  match stage with
  | .primary => decide (17 < squareMetresPerStudent)
  | .middle => decide (22 < squareMetresPerStudent)

theorem middleSchoolBaseline :
    schoolProvisionBaseline .middle = (20000, 36) ∧ exceedsLandAreaBaseline .middle 22 = false := by decide

example : exceedsLandAreaBaseline .primary 18 = true := by decide
example : exceedsLandAreaBaseline .primary 17 = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市中小学校用地保护条例»
