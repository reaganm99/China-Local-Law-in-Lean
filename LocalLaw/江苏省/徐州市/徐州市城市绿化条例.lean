import Std

/- 《徐州市城市绿化条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-10-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城市绿化条例»

/- 原文
第九条　建设工程项目附属绿化工程应当与主体工程同步规划、同步设计，统一安排绿化工程施工，并在主体工程建成后的第一个绿化季节完成，所需资金列入工程总预算。
-/

/- 建设工程项目附属绿化工程。附属绿化工程应当同步规划、同步设计，统一安排施工，在主体完工后的第一个绿化季节完成并计入工程总预算。 -/
def article9Complies (plansTogether designsTogether coordinatedConstruction
    finishesInFirstGreeningSeason includedInTotalBudget : Bool) : Bool :=
  plansTogether && designsTogether && coordinatedConstruction &&
    finishesInFirstGreeningSeason && includedInTotalBudget

theorem article9ScheduleAndBudget (finishesInFirstGreeningSeason includedInTotalBudget : Bool) :
    article9Complies true true true finishesInFirstGreeningSeason includedInTotalBudget =
      (finishesInFirstGreeningSeason && includedInTotalBudget) := by rfl

example : article9Complies true true true true true = true := by decide
example : article9Complies true true true false true = false := by decide
example : article9Complies true true true true false = false := by decide

/- 原文
第三十三条　除抢险救灾外，临时占用绿地，大修剪、移植或者砍伐城市树木的，施工单位应当在现场显著位置设立公示牌进行公示。公示牌应当注明批准机关、项目名称、施工期限、施工单位、施工负责人及监督电话。公示期自施工之日起至完工之日止。
-/

/- 城市绿地临时占用和树木施工现场公示。抢险救灾免于本条施工公示；其他列明的施工应有显著公示位置、完整公示信息，并从施工日起公示至完工。 -/
def article33Complies (coveredWork emergencyRescue prominentOnSite approvalAuthority projectName
    constructionPeriod contractor responsiblePerson oversightPhone
    postedFromStartThroughCompletion : Bool) : Bool :=
  !coveredWork || emergencyRescue ||
    (prominentOnSite && approvalAuthority && projectName && constructionPeriod && contractor &&
      responsiblePerson && oversightPhone && postedFromStartThroughCompletion)

theorem article33MissingPhone (emergencyRescue : Bool) :
    article33Complies true emergencyRescue true true true true true true false true =
      emergencyRescue := by cases emergencyRescue <;> rfl

example : article33Complies true false true true true true true true true true = true := by decide
example : article33Complies true false true true true true true true false true = false := by decide
example : article33Complies true true false false false false false false false false = true := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市城市绿化条例»
