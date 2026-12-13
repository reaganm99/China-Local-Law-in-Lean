import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第四十五条（节选）　管道燃气设施安装验收合格后，保修期不低于二年。
管道燃气设施保修期
-/
-- 管道燃气设施保修期。安装验收合格后，按整月核对最低期限。
def warranty_b298f7706940_45 (installationAccepted : Bool) (months : Nat) : Bool :=
  installationAccepted && decide (24 ≤ months)
theorem rule_b298f7706940_45 : warranty_b298f7706940_45 true 24 = true ∧ warranty_b298f7706940_45 true 23 = false := by decide
example : warranty_b298f7706940_45 true 24 = true := by decide
example : warranty_b298f7706940_45 true 25 = true := by decide
example : warranty_b298f7706940_45 true 23 = false := by decide
example : warranty_b298f7706940_45 false 24 = false := by decide

end LocalLaw.Supplement
