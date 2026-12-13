import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第二十三条（节选）　假冒伪劣商品被查获公告后，违法行为人自公告之日起满十五日不到监督管理部门接受处理的，监督管理部门可以将假冒伪劣商品连同涉案物品予以没收，但不免除违法行为人的其他法律责任。
查获公告后的没收权限
-/
-- 查获公告后的没收权限。公告日起满十五日仍未到监督管理部门接受处理时可以没收，其他法律责任不免。
def confiscation_cc1bc7fc310f_23 (announced noAppearance : Bool) (elapsedDays : Nat) : Bool :=
  announced && noAppearance && decide (15 ≤ elapsedDays)
theorem rule_cc1bc7fc310f_23 : confiscation_cc1bc7fc310f_23 true true 15 = true ∧ confiscation_cc1bc7fc310f_23 true true 14 = false := by decide
example : confiscation_cc1bc7fc310f_23 true true 15 = true := by decide
example : confiscation_cc1bc7fc310f_23 true true 14 = false := by decide
example : confiscation_cc1bc7fc310f_23 false true 16 = false := by decide
example : confiscation_cc1bc7fc310f_23 true false 15 = false := by decide

end LocalLaw.Supplement
