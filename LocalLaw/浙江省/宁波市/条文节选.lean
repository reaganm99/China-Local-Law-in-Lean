import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《宁波市公路养护管理条例》 · 原文第 32 行起
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cdb58b740947
本条例适用于本市行政区域内国道、省道、县道、乡道和村道的养护管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808174bf97d20174cdb58b740947

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_国道、省道、县道、乡道和村道的养护管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_国道、省道、县道、乡道和村道的养护管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808174bf97d20174cdb58b740947

/- 《宁波市机动车维修业管理条例》 · 原文第 48 行起
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0470757ed0
本市行政区域内机动车维修业经营活动以及对经营活动实施的监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817b9fa115017bbe0470757ed0

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_机动车维修业经营活动以及对经营活动实施的监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_机动车维修业经营活动以及对经营活动实施的监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817b9fa115017bbe0470757ed0
