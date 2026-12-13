import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三条（节选）　本条例所称的气候资源，是指可以被人类生产和生活利用的太阳辐射、热量、云水、风和大气成分等自然物质和能量。
可利用的气候资源类型
-/
-- 限可被人类生产和生活利用的自然物质和能量。未列明项不作扩大推断。
def climateResource_94a51d5fa0e1_3 (usableForProductionAndLife : Bool) (item : String) : Bool :=
  usableForProductionAndLife && (["太阳辐射", "热量", "云水", "风", "大气成分"] : List String).contains item
theorem rule_94a51d5fa0e1_3 : climateResource_94a51d5fa0e1_3 true "太阳辐射" = true ∧ climateResource_94a51d5fa0e1_3 false "太阳辐射" = false := by decide
example : climateResource_94a51d5fa0e1_3 true "太阳辐射" = true := by decide
example : climateResource_94a51d5fa0e1_3 true "大气成分" = true := by decide
example : climateResource_94a51d5fa0e1_3 false "太阳辐射" = false := by decide
example : climateResource_94a51d5fa0e1_3 true "未列项目" = false := by decide

end LocalLaw.Supplement
