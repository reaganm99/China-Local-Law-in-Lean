import Std

/- 《四平市物质文化遗产保护条例》
四平市人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
-/

namespace LocalLaw.«吉林省».«四平市».«四平市物质文化遗产保护条例»

/- 原文
第十七条　市、县（市）区人民政府应当利用红色文化遗产建设教育培训和研学旅行基地，开展爱国主义和革命传统教育，弘扬"听党指挥、敢于胜利、植根人民、一往无前"的四战四平精神，传承红色基因、赓续红色血脉、弘扬红色文化，让革命薪火代代相传，打造全国红色地标城市。
-/

/- 市及县（市）区政府利用红色文化遗产建设基地和开展教育。模型记录基地是否具有教育培训和研学旅行两项用途，以及是否开展爱国主义教育和革命传统教育。 -/
def baseAndEducationCompleted
    (trainingBase studyTravelBase patriotismEducation traditionalEducation : Bool) :
    Bool :=
  trainingBase && studyTravelBase && patriotismEducation && traditionalEducation

theorem traditionalEducationStillRequired (trainingBase studyTravelBase patriotismEducation : Bool) :
    baseAndEducationCompleted trainingBase studyTravelBase patriotismEducation false = false := by
  simp [baseAndEducationCompleted]

example : baseAndEducationCompleted true true true true = true := by decide

example : baseAndEducationCompleted true true true false = false := by decide

example : baseAndEducationCompleted true false true true = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市物质文化遗产保护条例»
