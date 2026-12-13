import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十六条（节选）　建设单位或者个人取得建设项目选址意见书后，在二年内未取得建设用地规划许可证的，建设项目选址意见书自行失效；取得建设用地规划许可证后，在二年内未取得建设工程规划许可证的，建设用地规划许可证自行失效；取得建设工程规划许可证后，在一年内未取得建筑工程施工许可证的，建设工程规划许可证自行失效。
规划三阶段证照自行失效
-/
-- 规划三阶段证照自行失效。依次从取得选址意见书、用地规划许可、工程规划许可起算，下一证分别为用地、工程规划、施工许可，按完整届满年数。
def permitExpiry_06da40a84176_36 (obtainedNextInTime : Bool) (stage elapsedYears : Nat) : Bool :=
  !obtainedNextInTime && ((stage == 1 && decide (2 ≤ elapsedYears)) || (stage == 2 && decide (2 ≤ elapsedYears)) || (stage == 3 && decide (1 ≤ elapsedYears)))
theorem rule_06da40a84176_36 : permitExpiry_06da40a84176_36 false 1 2 = true ∧ permitExpiry_06da40a84176_36 false 1 1 = false := by decide
example : permitExpiry_06da40a84176_36 false 1 2 = true := by decide
example : permitExpiry_06da40a84176_36 false 2 2 = true := by decide
example : permitExpiry_06da40a84176_36 false 3 1 = true := by decide
example : permitExpiry_06da40a84176_36 false 1 1 = false := by decide
example : permitExpiry_06da40a84176_36 false 2 1 = false := by decide
example : permitExpiry_06da40a84176_36 false 3 0 = false := by decide
example : permitExpiry_06da40a84176_36 true 3 1 = false := by decide

end LocalLaw.Supplement
