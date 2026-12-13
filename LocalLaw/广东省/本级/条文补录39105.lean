import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十八条（节选）　1998年7月1日前（不含本日）已经离退休的被保险人，保持原养老金水平，统一按基础养老金和过渡性养老金调整。
保留原养老金水平的日期界线
-/
-- 保留原养老金水平的日期界线。离退休日期为有效的八位公历日期，明确排除当日。
def pensionOld_dbc68c29efae_18 (insured : Bool) (retirementDate : Nat) : Bool :=
  insured && decide (retirementDate < 19980701)
theorem rule_dbc68c29efae_18 : pensionOld_dbc68c29efae_18 true 19980630 = true ∧ pensionOld_dbc68c29efae_18 true 19980701 = false := by decide
example : pensionOld_dbc68c29efae_18 true 19980630 = true := by decide
example : pensionOld_dbc68c29efae_18 true 19980701 = false := by decide
example : pensionOld_dbc68c29efae_18 true 19980702 = false := by decide
example : pensionOld_dbc68c29efae_18 false 19980601 = false := by decide

end LocalLaw.Supplement
