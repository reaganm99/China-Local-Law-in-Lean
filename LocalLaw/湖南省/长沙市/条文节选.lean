import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《长沙市房屋安全管理条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820739d6212
本市行政区域内国有土地上合法建造并投入使用房屋的安全管理适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612820739d6212

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_国有土地上合法建造并投入使用房屋的安全管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_国有土地上合法建造并投入使用房屋的安全管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612820739d6212

/- 《长沙高新技术产业开发区条例》 · 原文第 139 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827d0126a97
高新区内的派出机构应当在集中审批场所设立办公窗口，提供优质、高效、便捷的服务。

行为要求。主体为高新区内的派出机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612827d0126a97

def checkRule
    («主体为高新区内的派出机构» : Bool)
    («已确认适用» : Bool)
    («行为_在集中审批场所设立办公窗口，提供优质、高效、便捷的服务» : Option Bool) : Option Bool :=
  if «主体为高新区内的派出机构» && «已确认适用» then
    «行为_在集中审批场所设立办公窗口，提供优质、高效、便捷的服务»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612827d0126a97
