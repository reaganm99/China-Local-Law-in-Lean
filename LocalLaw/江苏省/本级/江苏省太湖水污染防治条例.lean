import Std

/- 《江苏省太湖水污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
-/

namespace LocalLaw.«江苏省».«本级».«江苏省太湖水污染防治条例»

/- 原文
第九条　太湖流域的一切单位和个人，应当遵守本条例，并有权对污染和破坏水环境的行为进行检举、控告。
在太湖流域水污染防治工作中作出显著成绩的单位和个人，由县级以上地方人民政府或者有关部门给予表彰和奖励。
-/

/- 显著贡献的表彰和奖励。单位和个人在太湖流域水污染防治工作中作出显著成绩，由县级以上地方人民政府或者有关部门给予表彰和奖励。 -/
inductive AwardSubject where
  | organization
  | individual
  | other

def basinAwardEligible (subject : AwardSubject) (basinPrevention significant : Bool) : Bool :=
  match subject with
  | .organization | .individual => basinPrevention && significant
  | .other => false

theorem significantContributionQualifies (subject : AwardSubject) :
    basinAwardEligible subject true true = (match subject with
      | .organization | .individual => true
      | .other => false) := by
  cases subject <;> decide

example : basinAwardEligible .individual true true = true := by decide
example : basinAwardEligible .organization true false = false := by decide

/- 原文
第十五条　省生态环境主管部门应当会同水利部门科学规划、合理设定太湖流域水环境质量监测点位（断面），制定水环境和污染监控系统建设计划，在日供水一万吨以上水厂所在的饮用水水源地、主要出入湖河道和市、县（市、区）行政交界断面，设立水质自动监控系统，定期组织水质状况监测、评价，并报告省人民政府，通报有关地方人民政府和省有关部门。自动监控系统所需的建设、运行、维护经费，列入各级部门预算。
-/

/- 自动监控系统经费的部门预算归属。该系统所需的建设、运行和维护经费列入各级部门预算。 -/
inductive SystemExpense where
  | construction
  | operation
  | maintenance
  | other

def includeInDepartmentBudget (expense : SystemExpense) (requiredForSystem : Bool) : Bool :=
  match expense with
  | .construction | .operation | .maintenance => requiredForSystem
  | .other => false

theorem requiredOperatingCostsBudgeted :
    includeInDepartmentBudget .operation true = true := by decide

example : includeInDepartmentBudget .maintenance true = true := by decide
example : includeInDepartmentBudget .construction false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省太湖水污染防治条例»
