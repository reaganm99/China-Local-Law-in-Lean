import Std

/- 《武威市防沙治沙条例》
武威市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
-/

namespace LocalLaw.«甘肃省».«武威市».«武威市防沙治沙条例»

/- 原文
第二十二条　市、县（区）人民政府林业草原行政主管部门应当加强对林草有害生物的监测预警、调查和防治工作，采取不污染环境及人畜和各种有益生物安全的防治措施，防止重大有害生物发生，保护沙区生物多样性。
-/

/- 市、县（区）林业草原主管部门的防治措施。主管部门采取的措施须同时满足不污染环境、保障人畜安全及保障有益生物安全的要求。各项安全评价由外部提供。 -/
def meetsEnvironmentalRequirement (pollutesEnvironment safeForPeopleAndLivestock safeForBeneficialOrganisms : Bool) : Bool :=
  !pollutesEnvironment && safeForPeopleAndLivestock && safeForBeneficialOrganisms

theorem pollutingMeasureFailsEnvironmentalRequirement (people beneficial : Bool) :
    meetsEnvironmentalRequirement true people beneficial = false := by
  rfl

example : meetsEnvironmentalRequirement false true true = true := rfl
example : meetsEnvironmentalRequirement true true true = false := rfl
example : meetsEnvironmentalRequirement false false true = false := rfl
example : meetsEnvironmentalRequirement false true false = false := rfl

end LocalLaw.«甘肃省».«武威市».«武威市防沙治沙条例»
