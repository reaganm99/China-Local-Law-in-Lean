import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第六十四条（节选）　示范区先行启动区包括吴江区黎里镇，青浦区金泽镇、朱家角镇，嘉善县西塘镇、姚庄镇。
示范区先行启动区的五镇范围
-/
-- 按引文中的区县补齐同组镇名前缀，只核对先行启动区，不用于水乡客厅范围。未列明项不作扩大推断。
def townRegion_49cd1e9671ef_64 (initialZone : Bool) (item : String) : Bool :=
  initialZone && (["吴江区黎里镇", "青浦区金泽镇", "青浦区朱家角镇", "嘉善县西塘镇", "嘉善县姚庄镇"] : List String).contains item
theorem rule_49cd1e9671ef_64 : townRegion_49cd1e9671ef_64 true "吴江区黎里镇" = true ∧ townRegion_49cd1e9671ef_64 false "吴江区黎里镇" = false := by decide
example : townRegion_49cd1e9671ef_64 true "吴江区黎里镇" = true := by decide
example : townRegion_49cd1e9671ef_64 true "嘉善县姚庄镇" = true := by decide
example : townRegion_49cd1e9671ef_64 false "吴江区黎里镇" = false := by decide
example : townRegion_49cd1e9671ef_64 true "未列项目" = false := by decide

end LocalLaw.Supplement
