import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《昆明市城市房地产交易管理条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da4da21935
本条例适用于昆明城市规划区国有土地范围内的房地产转让、抵押、租赁和中介服务活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127da4da21935

def checkRule
    («属于昆明城市规划区国有土地范围内所指地域» : Bool)
    («属于所列对象或事项_房地产转让、抵押、租赁和中介服务活动» : Bool) : Bool :=
  «属于昆明城市规划区国有土地范围内所指地域» && «属于所列对象或事项_房地产转让、抵押、租赁和中介服务活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127da4da21935

/- 《昆明市森林防火条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4cae113d1
本市行政区域内森林火灾的预防和扑救适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d4cae113d1

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_森林火灾的预防和扑救» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_森林火灾的预防和扑救»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d4cae113d1

/- 《昆明市气象灾害防御条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d28d6705e
本条例适用于本市行政区域内的气象灾害防御活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282d28d6705e

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_气象灾害防御活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_气象灾害防御活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282d28d6705e
