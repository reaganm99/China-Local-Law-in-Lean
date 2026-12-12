import Std

/- 《天津市实施《中华人民共和国义务教育法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2012-11-22
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国义务教育法》办法»

/- 原文
第十七条　撤并义务教育学校，区、县人民政府应当制定撤并方案，进行论证、公示后，报市人民政府批准。
撤并义务教育学校，应当符合学校设置规划的基本要求。
-/

/- 区、县人民政府撤并义务教育学校的程序和规划要求。区、县人民政府须制定方案，经论证、公示后报市政府批准，撤并须符合学校设置规划。 -/
def schoolMergerMeetsRequirements
    (hasPlan reviewedBeforeSubmission publicizedBeforeSubmission approved conformsToPlanning : Bool) : Bool :=
  hasPlan && reviewedBeforeSubmission && publicizedBeforeSubmission && approved && conformsToPlanning

theorem schoolMergerRequiresPlanningConformity
    (hasPlan reviewed publicized approved : Bool) :
    schoolMergerMeetsRequirements hasPlan reviewed publicized approved false = false := by
  simp [schoolMergerMeetsRequirements]

example : schoolMergerMeetsRequirements true true true true true = true := by decide
example : schoolMergerMeetsRequirements true true false true true = false := by decide

/- 原文
第四十四条　市人民政府应当按照国家有关规定制定本市学校学生人均公用经费标准并逐步提高。
特殊教育学校（班）学生人均公用经费标准应当高于普通学校学生人均公用经费标准。
-/

/- 特殊教育学校或班与普通学校的学生人均公用经费标准比较。特殊教育学校或班的学生人均公用经费标准必须高于普通学校的标准。 -/
def specialEducationFundingMeetsRequirement (special ordinary : Nat) : Bool :=
  decide (ordinary < special)

theorem equalFundingStandardsFail (standard : Nat) :
    specialEducationFundingMeetsRequirement standard standard = false := by
  simp [specialEducationFundingMeetsRequirement]

example : specialEducationFundingMeetsRequirement 1001 1000 = true := by decide
example : specialEducationFundingMeetsRequirement 1000 1000 = false := by decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国义务教育法》办法»
