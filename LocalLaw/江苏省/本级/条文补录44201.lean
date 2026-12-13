import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十三条（节选）　责任疫情报告人发现原报告传染病病人死亡时，应当于二十四小时内向原接受报告的卫生防疫机构报出传染病病人死亡报告卡；
死亡报告卡的受理机关与二十四小时时限
-/
-- 死亡报告卡的受理机关与二十四小时时限。限责任疫情报告人，自发现原报告病人死亡起以整分钟核对首项。
def deathReportWindow_2393661c19f3_23 (noticedDeathOfPreviouslyReportedPatient originalAgency deathReportCard : Bool) (elapsedMinutes : Nat) : Bool :=
  noticedDeathOfPreviouslyReportedPatient && originalAgency && deathReportCard && decide (elapsedMinutes ≤ 24 * 60)
theorem rule_2393661c19f3_23 : deathReportWindow_2393661c19f3_23 true true true 0 = true ∧ deathReportWindow_2393661c19f3_23 true true true 1441 = false := by decide
example : deathReportWindow_2393661c19f3_23 true true true 0 = true := by decide
example : deathReportWindow_2393661c19f3_23 true true true 1440 = true := by decide
example : deathReportWindow_2393661c19f3_23 true true true 1441 = false := by decide
example : deathReportWindow_2393661c19f3_23 true false true 12 = false := by decide
example : deathReportWindow_2393661c19f3_23 true true false 23 = false := by decide
example : deathReportWindow_2393661c19f3_23 false true true 10 = false := by decide

end LocalLaw.Supplement
