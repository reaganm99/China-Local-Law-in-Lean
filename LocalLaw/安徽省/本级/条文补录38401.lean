import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第七十条（节选）　驾驶机动车超过规定时速的，按以下规定处罚：\（一）超过规定时速百分之十以上不到百分之二十的，处五十元罚款；在高速公路上的处一百元罚款；\（二）超过规定时速百分之二十以上不到百分之五十的，处一百元罚款；在高速公路上的处二百元罚款；\（三）超过规定时速百分之五十以上不到百分之一百的，处五百元罚款；在高速公路上的处一千元罚款；\（四）超过规定时速百分之一百以上的，处二千元罚款。
超速比例与罚款分档
-/
-- 超速比例与罚款分档。速度单位相同且限速为正，按元比较，低于百分之十不在本条分档内。
def speedPenalty_aef7a980b8d3_70 (expressway : Bool) (limit actual fine : Nat) : Bool :=
  decide (0 < limit ∧ 110 * limit ≤ 100 * actual) && fine == (if 100 * actual < 120 * limit then (if expressway then 100 else 50) else if 100 * actual < 150 * limit then (if expressway then 200 else 100) else if 100 * actual < 200 * limit then (if expressway then 1000 else 500) else 2000)
theorem rule_aef7a980b8d3_70 : speedPenalty_aef7a980b8d3_70 false 100 110 50 = true ∧ speedPenalty_aef7a980b8d3_70 false 100 109 50 = false := by decide
example : speedPenalty_aef7a980b8d3_70 false 100 110 50 = true := by decide
example : speedPenalty_aef7a980b8d3_70 true 100 119 100 = true := by decide
example : speedPenalty_aef7a980b8d3_70 false 100 120 100 = true := by decide
example : speedPenalty_aef7a980b8d3_70 true 100 150 1000 = true := by decide
example : speedPenalty_aef7a980b8d3_70 false 100 199 500 = true := by decide
example : speedPenalty_aef7a980b8d3_70 true 100 200 2000 = true := by decide
example : speedPenalty_aef7a980b8d3_70 false 100 109 50 = false := by decide
example : speedPenalty_aef7a980b8d3_70 true 100 120 100 = false := by decide
example : speedPenalty_aef7a980b8d3_70 false 100 150 100 = false := by decide
example : speedPenalty_aef7a980b8d3_70 true 100 200 1000 = false := by decide

end LocalLaw.Supplement
