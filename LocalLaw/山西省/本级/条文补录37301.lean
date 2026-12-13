import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第二条（节选）　本条例所称气候资源，是指可以被人类生产和生活利用的太阳辐射、热量、风、云水和大气成分等能量和自然物质。
可利用的气候资源类型
-/
-- 限可被人类生产和生活利用的自然物质和能量。未列明项不作扩大推断。
def climateResource_8722c52b9c5c_2 (usableForProductionAndLife : Bool) (item : String) : Bool :=
  usableForProductionAndLife && (["太阳辐射", "热量", "风", "云水", "大气成分"] : List String).contains item
theorem rule_8722c52b9c5c_2 : climateResource_8722c52b9c5c_2 true "太阳辐射" = true ∧ climateResource_8722c52b9c5c_2 false "太阳辐射" = false := by decide
example : climateResource_8722c52b9c5c_2 true "太阳辐射" = true := by decide
example : climateResource_8722c52b9c5c_2 true "大气成分" = true := by decide
example : climateResource_8722c52b9c5c_2 false "太阳辐射" = false := by decide
example : climateResource_8722c52b9c5c_2 true "未列项目" = false := by decide

end LocalLaw.Supplement
