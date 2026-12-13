import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十三条（节选）　申请驾驶大中型长途客车以及运载爆炸物品、易燃易爆化学物品、剧毒、放射性等危险物品的机动车驾驶人，应当有三年以上驾驶该型机动车的驾驶经历，并且在申请之日前三年内无重大以上道路交通责任事故和前三个记分周期内无满分记录。
申请驾驶大中型长途客车的经历和记录要求
-/
-- 申请驾驶大中型长途客车的经历和记录要求。以申请日前同型机动车完整驾驶年数、前三年内无重大以上道路交通责任事故及前三个记分周期无满分记录核对，其他车型未译。
def coachDriverEligibility_d3f68cd1e21b_43 (largeOrMiddleCoach noMajorLiabilityInThreeYears noFullScoreInThreeCycles : Bool) (sameTypeYears : Nat) : Bool :=
  largeOrMiddleCoach && noMajorLiabilityInThreeYears && noFullScoreInThreeCycles && decide (3 ≤ sameTypeYears)
theorem rule_d3f68cd1e21b_43 : coachDriverEligibility_d3f68cd1e21b_43 true true true 3 = true ∧ coachDriverEligibility_d3f68cd1e21b_43 true true true 2 = false := by decide
example : coachDriverEligibility_d3f68cd1e21b_43 true true true 3 = true := by decide
example : coachDriverEligibility_d3f68cd1e21b_43 true true true 4 = true := by decide
example : coachDriverEligibility_d3f68cd1e21b_43 true true true 2 = false := by decide
example : coachDriverEligibility_d3f68cd1e21b_43 true false true 4 = false := by decide
example : coachDriverEligibility_d3f68cd1e21b_43 true true false 4 = false := by decide
example : coachDriverEligibility_d3f68cd1e21b_43 false true true 3 = false := by decide

end LocalLaw.Supplement
