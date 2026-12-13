import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十四条（节选）　采伐胸高直径五厘米以上（含五厘米）所消耗的立木蓄积，纳入采伐限额管理范围。但农村居民采伐自留地和宅基地上个人所有的零星树木以及自留山上的薪炭林除外。
采伐限额管理的胸径与例外
-/
-- 采伐限额管理的胸径与例外。胸高直径以毫米表示，第一例外限自留地或宅基地个人所有的零星树木，第二例外限自留山薪炭林。
def fellingQuota_e22dfacb51db_34 (rural ownScatteredOnPlot fuelwoodOnOwnHill : Bool) (diameterMm : Nat) : Bool :=
  decide (50 ≤ diameterMm) && !(rural && (ownScatteredOnPlot || fuelwoodOnOwnHill))
theorem rule_e22dfacb51db_34 : fellingQuota_e22dfacb51db_34 false false false 50 = true ∧ fellingQuota_e22dfacb51db_34 false false false 49 = false := by decide
example : fellingQuota_e22dfacb51db_34 false false false 50 = true := by decide
example : fellingQuota_e22dfacb51db_34 true false false 51 = true := by decide
example : fellingQuota_e22dfacb51db_34 false false false 49 = false := by decide
example : fellingQuota_e22dfacb51db_34 true true false 50 = false := by decide
example : fellingQuota_e22dfacb51db_34 true false true 60 = false := by decide

end LocalLaw.Supplement
