import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十六条（节选）　乡（镇）、街道和人员生产稳定、适龄青年在三十人以上的企业事业单位，应当单独建立民兵组织。
单独建组织的地区和单位
-/
-- 单独建组织的地区和单位。限乡镇街道或人员生产稳定且适龄青年达门槛的企事业单位，不处理后句安排。
def separateBody_44d0d7093bf8_16 (townOrStreet organization stableWorkforce : Bool) (eligible : Nat) : Bool :=
  townOrStreet || (organization && stableWorkforce && decide (30 ≤ eligible))
theorem rule_44d0d7093bf8_16 : separateBody_44d0d7093bf8_16 true false false 0 = true ∧ separateBody_44d0d7093bf8_16 false true true 29 = false := by decide
example : separateBody_44d0d7093bf8_16 true false false 0 = true := by decide
example : separateBody_44d0d7093bf8_16 false true true 30 = true := by decide
example : separateBody_44d0d7093bf8_16 false true true 29 = false := by decide
example : separateBody_44d0d7093bf8_16 false true false 30 = false := by decide
example : separateBody_44d0d7093bf8_16 false false true 30 = false := by decide

end LocalLaw.Supplement
