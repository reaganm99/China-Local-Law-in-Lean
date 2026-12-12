import Std

/- 《宁夏回族自治区社会科学普及条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2012-08-01，施行日 2012-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会科学普及条例»

/- 原文
第七条　各级人民政府应当加强对社会科学普及工作的领导，将社会科学普及工作纳入国民经济和社会发展规划及年度计划，制定促进社会科学普及工作发展的具体措施，为开展社会科学普及工作提供保障。
县级以上人民政府应当建立社会科学普及工作协调制度，加强对社会科学普及工作的组织协调和督促检查。
-/

/- 第一款规划和计划义务。各级政府都应将社会科学普及工作纳入国民经济和社会发展规划及年度计划，本模型仅检查这两个纳入事项。 -/
def plansIncludePopularization (developmentPlan annualPlan : Bool) : Bool :=
  developmentPlan && annualPlan

theorem annual_plan_alone_insufficient :
    plansIncludePopularization false true = false := rfl

example : plansIncludePopularization true true = true := rfl
example : plansIncludePopularization true false = false := rfl

/- 原文
第十七条　社会科学普及经费和捐赠款物应当用于社会科学普及事业，任何组织和个人不得挪用、挤占和截留。
-/

/- 经费和捐赠款物的用途。同时检查是否用于社会科学普及事业，以及是否存在挪用、挤占或截留。 -/
def properUse (forPopularization diverted crowdedOut withheld : Bool) : Bool :=
  forPopularization && !(diverted || crowdedOut || withheld)

theorem withholding_fails_use_check (diverted crowdedOut : Bool) :
    properUse true diverted crowdedOut true = false := by
  cases diverted <;> cases crowdedOut <;> rfl

example : properUse true false false false = true := rfl
example : properUse true false true false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会科学普及条例»
