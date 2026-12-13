import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第四十七条（节选）　取得临时用地规划许可证后六个月内，未申请办理临时用地手续的，该许可证失效。取得临时建设工程规划许可证后六个月内，未开工建设的，该许可证失效。
两种临时规划许可失效事由
-/
-- 真指临时用地规划许可，假指临时建设工程规划许可。自取得后已经过的整月数及六个月期内是否申请、开工均须核实。
def temporaryLapse_ec7ce2025d74_47 (landPermit : Bool) (completedMonths : Nat) (appliedInTime startedInTime : Bool) : Bool :=
  decide (6 ≤ completedMonths) && (if landPermit then !appliedInTime else !startedInTime)
theorem rule_ec7ce2025d74_47 : temporaryLapse_ec7ce2025d74_47 true 6 false true = true ∧ temporaryLapse_ec7ce2025d74_47 true 5 false false = false := by decide
example : temporaryLapse_ec7ce2025d74_47 true 6 false true = true := by decide
example : temporaryLapse_ec7ce2025d74_47 false 6 true false = true := by decide
example : temporaryLapse_ec7ce2025d74_47 true 5 false false = false := by decide
example : temporaryLapse_ec7ce2025d74_47 true 6 true false = false := by decide
example : temporaryLapse_ec7ce2025d74_47 false 6 false true = false := by decide

end LocalLaw.Supplement
