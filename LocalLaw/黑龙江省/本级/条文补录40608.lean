import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十一条（节选）　上级政府在开发利用民族乡区域内资源办企业时，所需要的职工，应在民族乡招收一部分，其中要有少数民族。
民族乡企业招工
-/
-- 民族乡企业招工。限上级政府开发利用乡内资源办企业，本地招收须含少数民族，不设原文未明订的比例。
def localRecruits_8d80eb2d91e9_21 (higherGovUsingTownResources : Bool) (staff localHires localMinorityHires : Nat) : Bool :=
  higherGovUsingTownResources && decide (0 < localMinorityHires) && decide (localMinorityHires ≤ localHires) && decide (localHires ≤ staff)
theorem rule_8d80eb2d91e9_21 : localRecruits_8d80eb2d91e9_21 true 5 2 1 = true ∧ localRecruits_8d80eb2d91e9_21 true 5 2 0 = false := by decide
example : localRecruits_8d80eb2d91e9_21 true 5 2 1 = true := by decide
example : localRecruits_8d80eb2d91e9_21 true 1 1 1 = true := by decide
example : localRecruits_8d80eb2d91e9_21 true 5 2 0 = false := by decide
example : localRecruits_8d80eb2d91e9_21 true 5 0 0 = false := by decide
example : localRecruits_8d80eb2d91e9_21 true 5 6 1 = false := by decide
example : localRecruits_8d80eb2d91e9_21 false 5 2 1 = false := by decide

end LocalLaw.Supplement
