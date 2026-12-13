import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十五条（节选）　下列地区应当开展地震小区划工作：（一）地震重点监视防御区内的城市和位于地震动参数0.15g以上的城市；
城市地震小区划要求
-/
-- 城市地震小区划要求。仅第一项，地震动参数以百分之一重力加速度为单位，重点监视防御区内城市另列。
def seismicZoning_314815dd714e_25 (city inPriorityArea : Bool) (hundredthsG : Nat) : Bool :=
  city && (inPriorityArea || decide (15 ≤ hundredthsG))
theorem rule_314815dd714e_25 : seismicZoning_314815dd714e_25 true true 14 = true ∧ seismicZoning_314815dd714e_25 true false 14 = false := by decide
example : seismicZoning_314815dd714e_25 true true 14 = true := by decide
example : seismicZoning_314815dd714e_25 true false 15 = true := by decide
example : seismicZoning_314815dd714e_25 true false 14 = false := by decide
example : seismicZoning_314815dd714e_25 false true 16 = false := by decide

end LocalLaw.Supplement
