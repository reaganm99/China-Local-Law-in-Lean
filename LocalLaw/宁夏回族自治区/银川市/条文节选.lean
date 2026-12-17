import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《银川市政公用事业特许经营管理条例》 · 原文第 39 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825e1946852
在本市行政区域内从事市政公用事业特许经营活动和监督管理工作适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612825e1946852

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事市政公用事业特许经营活动和监督管理工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_从事市政公用事业特许经营活动和监督管理工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612825e1946852

/- 《银川市流动人口服务管理条例》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e279992166
本条例适用于本市行政区域内的流动人口服务管理工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e279992166

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_流动人口服务管理工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_流动人口服务管理工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e279992166
