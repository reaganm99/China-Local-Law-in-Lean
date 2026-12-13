import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十八条（节选）　国家农业技术推广人员在县、乡两级直接从事农业技术推广工作满三十年（女性满二十五年），其中在乡（镇）（不含县级政府所在地的乡镇）直接从事农业技术推广工作满二十年（女性满十五年），退休时其退休金按退休前原标准工资的百分之百计发。
原标准工资全额计发的两层年资
-/
-- 原标准工资全额计发的两层年资。限列明的国家农业技术推广人员，直接从事的县乡年数和其中排除县政府所在地后的乡镇年数分别核算。
def pensionEligibility_80597f834cfb_18 (eligibleWorker female : Bool) (service township : Nat) : Bool :=
  eligibleWorker && decide (township ≤ service ∧ (if female then 25 else 30) ≤ service ∧ (if female then 15 else 20) ≤ township)
theorem rule_80597f834cfb_18 : pensionEligibility_80597f834cfb_18 true true 25 15 = true ∧ pensionEligibility_80597f834cfb_18 true true 25 14 = false := by decide
example : pensionEligibility_80597f834cfb_18 true true 25 15 = true := by decide
example : pensionEligibility_80597f834cfb_18 true false 30 20 = true := by decide
example : pensionEligibility_80597f834cfb_18 true true 25 14 = false := by decide
example : pensionEligibility_80597f834cfb_18 true false 29 20 = false := by decide
example : pensionEligibility_80597f834cfb_18 true false 30 19 = false := by decide
example : pensionEligibility_80597f834cfb_18 false true 25 15 = false := by decide

end LocalLaw.Supplement
