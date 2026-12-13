import Std

/- 《长春市城乡规划条例》
长春市人民代表大会常务委员会 · 索引公布日 2010-04-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
-/

namespace LocalLaw.«吉林省».«长春市».«长春市城乡规划条例»

/- 原文
第二十九条　选址意见书自核发之日起一年内，建设项目未获得有关部门批准或者核准的，选址意见书自行失效。
-/

/- 全文。核发一年内项目未获批准核准，选址意见书自行失效。 -/
def selectionOpinionExpires29 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (1 ≤ anniversaryReached) && !completedInTime
theorem selectionOpinionExpires29AtDeadline : selectionOpinionExpires29 1 false = true := by decide
example : selectionOpinionExpires29 0 false = false := by decide
example : selectionOpinionExpires29 1 true = false := by decide

/- 原文
第三十四条　建设用地规划许可证自核发之日起两年内，建设项目未取得建设用地审批手续的，建设用地规划许可证自行失效。
-/

/- 全文。两年内项目未取得建设用地审批手续，建设用地规划许可证自行失效。 -/
def landPlanningPermitExpires34 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (2 ≤ anniversaryReached) && !completedInTime
theorem landPlanningPermitExpires34AtDeadline : landPlanningPermitExpires34 2 false = true := by decide
example : landPlanningPermitExpires34 1 false = false := by decide
example : landPlanningPermitExpires34 2 true = false := by decide

/- 原文
第四十一条　建设工程规划许可证自核发之日起两年内，建设项目未依法取得施工许可证的，建设工程规划许可证自行失效。
-/

/- 全文。两年内项目未依法取得施工许可证，建设工程规划许可证自行失效。 -/
def constructionPlanningPermitExpires41 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (2 ≤ anniversaryReached) && !completedInTime
theorem constructionPlanningPermitExpires41AtDeadline : constructionPlanningPermitExpires41 2 false = true := by decide
example : constructionPlanningPermitExpires41 1 false = false := by decide
example : constructionPlanningPermitExpires41 2 true = false := by decide

/- 原文
第六十三条　乡村建设规划许可证自核发之日起一年内，建设项目未取得建设用地批准手续，乡村建设规划许可证自行失效。
-/

/- 全文。一年内项目未取得建设用地批准手续，乡村建设规划许可证自行失效。 -/
def villagePlanningPermitExpires63 (anniversaryReached : Nat) (completedInTime : Bool) : Bool :=
  decide (1 ≤ anniversaryReached) && !completedInTime
theorem villagePlanningPermitExpires63AtDeadline : villagePlanningPermitExpires63 1 false = true := by decide
example : villagePlanningPermitExpires63 0 false = false := by decide
example : villagePlanningPermitExpires63 1 true = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市城乡规划条例»
