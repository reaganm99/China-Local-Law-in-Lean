import Std

/- 《江苏省社会科学普及促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2016-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
-/

namespace LocalLaw.«江苏省».«本级».«江苏省社会科学普及促进条例»

/- 原文
第十三条　工会、共青团、妇联、科协等团体应当按照本地区社会科学普及规划和工作计划，根据工作对象的特点开展社会科学普及活动。
-/

/- 相关团体的普及活动。活动遵循本地区普及规划、工作计划并考虑对象特点 -/
def groupActivityComplies (regionalPlan workPlan audienceFit : Bool) : Prop :=
  regionalPlan = true ∧ workPlan = true ∧ audienceFit = true

theorem missingWorkPlanFails (regionalPlan audienceFit : Bool) :
    ¬ groupActivityComplies regionalPlan false audienceFit := by
  intro h
  cases h.2.1

example : groupActivityComplies true true true := by unfold groupActivityComplies; decide
example : ¬ groupActivityComplies true true false := by unfold groupActivityComplies; decide

/- 原文
第二十七条　社会科学普及经费和社会组织、个人资助社会科学普及事业的财产，应当用于社会科学普及事业，任何单位和个人不得挤占、截留、挪用。
-/

/- 普及经费及资助财产。财产应当用于社会科学普及事业，同时不得挤占、截留或挪用 -/
def useComplies (forPopularization encroached withheld diverted : Bool) : Prop :=
  forPopularization = true ∧ encroached = false ∧ withheld = false ∧ diverted = false

theorem withholdingFails (forPopularization encroached diverted : Bool) :
    ¬ useComplies forPopularization encroached true diverted := by
  intro h
  cases h.2.2.1

example : useComplies true false false false := by unfold useComplies; decide
example : ¬ useComplies false false false false := by unfold useComplies; decide

end LocalLaw.«江苏省».«本级».«江苏省社会科学普及促进条例»
