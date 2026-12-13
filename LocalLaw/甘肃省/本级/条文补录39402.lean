import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十八条（节选）　在道路同方向划有二条以上机动车道的，大型载客汽车、载货汽车、摩托车、轮式自行机械车在右侧车道行驶，其他客车在左侧车道行驶，但超越前方车辆时除外。
同方向多车道分道规定
-/
-- 同方向多车道分道规定。真组为大型载客汽车、载货汽车、摩托车、轮式自行机械车，假组限其他客车。只取左右车道，排除超车。
def laneRule_00d78b626194_58 (overtaking rightGroup onRight : Bool) (lanes : Nat) : Bool :=
  !overtaking && decide (2 ≤ lanes) && (rightGroup == onRight)
theorem rule_00d78b626194_58 : laneRule_00d78b626194_58 false true true 2 = true ∧ laneRule_00d78b626194_58 false false true 2 = false := by decide
example : laneRule_00d78b626194_58 false true true 2 = true := by decide
example : laneRule_00d78b626194_58 false false false 3 = true := by decide
example : laneRule_00d78b626194_58 false false true 2 = false := by decide
example : laneRule_00d78b626194_58 false true false 2 = false := by decide
example : laneRule_00d78b626194_58 true true true 3 = false := by decide
example : laneRule_00d78b626194_58 false true true 1 = false := by decide

end LocalLaw.Supplement
