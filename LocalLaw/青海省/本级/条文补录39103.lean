import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第四十条（节选）　建设单位或者个人取得乡村建设规划许可证后，在二年内未办理用地审批手续和开工手续的，乡村建设规划许可证自行失效。
乡村建设规划许可的失效
-/
-- 乡村建设规划许可的失效。只译取得后两年届满时两项手续均未办理的明确分支，单项缺失不在此判断。
def ruralLapse_06da40a84176_40 (permit landApproval startedFormalities : Bool) (years : Nat) : Bool :=
  permit && decide (2 ≤ years) && !landApproval && !startedFormalities
theorem rule_06da40a84176_40 : ruralLapse_06da40a84176_40 true false false 2 = true ∧ ruralLapse_06da40a84176_40 true false false 1 = false := by decide
example : ruralLapse_06da40a84176_40 true false false 2 = true := by decide
example : ruralLapse_06da40a84176_40 true false false 1 = false := by decide
example : ruralLapse_06da40a84176_40 true true false 2 = false := by decide
example : ruralLapse_06da40a84176_40 true false true 2 = false := by decide

end LocalLaw.Supplement
