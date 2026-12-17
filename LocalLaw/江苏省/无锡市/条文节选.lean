import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《无锡市养老机构条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b8ce7c006f
本市行政区域内养老机构的规划建设、设立和终止、扶持发展、服务规范、运营及相关管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808174a08a160174a0b8ce7c006f

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_养老机构的规划建设、设立和终止、扶持发展、服务规范、运营及相关管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_养老机构的规划建设、设立和终止、扶持发展、服务规范、运营及相关管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808174a08a160174a0b8ce7c006f

/- 《无锡市历史文化遗产保护条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4416e0524
本市行政区域内历史文化遗产的保护、利用及其相关的管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127c4416e0524

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_历史文化遗产的保护、利用及其相关的管理活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_历史文化遗产的保护、利用及其相关的管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127c4416e0524
