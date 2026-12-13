import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十一条（节选）　居民委员会、村民委员会的档案管理人员，负责收集、保管本居民委员会、村民委员会的档案。
档案收集与保管的属地对应
-/
-- 管理人员须属于原文两类委员会之一，核对具体职责和档案归属。
def committeeArchive_a0809deadbb0_11 (archivist : Bool) (committee recordsOwner : Nat) (action : String) : Bool :=
  archivist && committee == recordsOwner && (action == "收集" || action == "保管")
theorem rule_a0809deadbb0_11 : committeeArchive_a0809deadbb0_11 true 2 2 "收集" = true ∧ committeeArchive_a0809deadbb0_11 true 2 3 "保管" = false := by decide
example : committeeArchive_a0809deadbb0_11 true 2 2 "收集" = true := by decide
example : committeeArchive_a0809deadbb0_11 true 3 3 "保管" = true := by decide
example : committeeArchive_a0809deadbb0_11 true 2 3 "保管" = false := by decide
example : committeeArchive_a0809deadbb0_11 false 3 3 "保管" = false := by decide
example : committeeArchive_a0809deadbb0_11 true 3 3 "销毁" = false := by decide

end LocalLaw.Supplement
