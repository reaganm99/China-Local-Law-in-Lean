import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第四十三条（节选）　本办法所称以上、以下均包括本级、本数，所称县包括自治县、县级市和市辖区，所称乡包括民族乡和镇。
本办法以上以下含本数
-/
-- 本办法以上以下含本数。真为以上，假为以下，只译数值口径。
def inclusiveLevel_63b1c111e238_43 (above : Bool) (value boundary : Nat) : Bool :=
  if above then decide (boundary ≤ value) else decide (value ≤ boundary)
theorem rule_63b1c111e238_43 : inclusiveLevel_63b1c111e238_43 true 10 10 = true ∧ inclusiveLevel_63b1c111e238_43 true 9 10 = false := by decide
example : inclusiveLevel_63b1c111e238_43 true 10 10 = true := by decide
example : inclusiveLevel_63b1c111e238_43 false 10 10 = true := by decide
example : inclusiveLevel_63b1c111e238_43 true 9 10 = false := by decide
example : inclusiveLevel_63b1c111e238_43 false 11 10 = false := by decide

end LocalLaw.Supplement
