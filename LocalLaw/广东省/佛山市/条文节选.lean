import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《佛山市城市轨道交通管理条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f95688f4229b
本条例适用于本市行政区域内城市轨道交通的规划、建设、运营以及安全管理、互联互通等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818187c29b140187f95688f4229b

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_城市轨道交通的规划、建设、运营以及安全管理、互联互通等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_城市轨道交通的规划、建设、运营以及安全管理、互联互通等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818187c29b140187f95688f4229b

/- 《佛山市机动车和非道路移动机械排气污染防治条例》 · 原文第 54 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bdbd9bc5a3019
本条例适用于本市行政区域内机动车和非道路移动机械排气污染防治。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5b96a292396016bdbd9bc5a3019

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_机动车和非道路移动机械排气污染防治» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_机动车和非道路移动机械排气污染防治»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b96a292396016bdbd9bc5a3019
