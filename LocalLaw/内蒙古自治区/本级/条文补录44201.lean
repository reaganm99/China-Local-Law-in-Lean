import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第十条（节选）　地下电力电缆线路保护区：地下电缆为电缆线路地面标桩两侧各0.75米所形成的两平行线内的区域；
地下电缆保护区首项
-/
-- 地下电缆保护区首项。输入相对于地面标桩连线的两侧垂直距离，按厘米表示，未处理水域电缆。
def buriedCableZone_cf1ce8b61574_10 (underground : Bool) (distanceCm : Nat) : Bool :=
  underground && decide (distanceCm ≤ 75)
theorem rule_cf1ce8b61574_10 : buriedCableZone_cf1ce8b61574_10 true 0 = true ∧ buriedCableZone_cf1ce8b61574_10 true 76 = false := by decide
example : buriedCableZone_cf1ce8b61574_10 true 0 = true := by decide
example : buriedCableZone_cf1ce8b61574_10 true 75 = true := by decide
example : buriedCableZone_cf1ce8b61574_10 true 76 = false := by decide
example : buriedCableZone_cf1ce8b61574_10 false 71 = false := by decide

end LocalLaw.Supplement
