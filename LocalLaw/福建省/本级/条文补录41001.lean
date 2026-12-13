import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十四条（节选）　矿山企业发放的劳动防护用品必须是合格产品，发放量不得低于国家制定的标准。
矿山企业劳动防护用品
-/
-- 矿山企业劳动防护用品。按同种用品相同计量单位核对合格与发放量国家下限。
def protectiveSupplies_536d3066d874_24 (qualified : Bool) (issued minimum : Nat) : Bool :=
  qualified && decide (minimum ≤ issued)
theorem rule_536d3066d874_24 : protectiveSupplies_536d3066d874_24 true 8 8 = true ∧ protectiveSupplies_536d3066d874_24 true 7 8 = false := by decide
example : protectiveSupplies_536d3066d874_24 true 8 8 = true := by decide
example : protectiveSupplies_536d3066d874_24 true 9 8 = true := by decide
example : protectiveSupplies_536d3066d874_24 true 7 8 = false := by decide
example : protectiveSupplies_536d3066d874_24 false 8 8 = false := by decide

end LocalLaw.Supplement
