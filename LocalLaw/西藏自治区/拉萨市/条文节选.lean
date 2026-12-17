import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《拉萨市地名管理条例》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201b0fe052e19
本市行政区域内地名的命名、更名、销名、地名标准化处理、标准地名的使用、地名标志的设置和地名档案的管理等适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808171e9e181017201b0fe052e19

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_地名的命名、更名、销名、地名标准化处理、标准地名的使用、地名标志的设置和地名档案的管理等» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_地名的命名、更名、销名、地名标准化处理、标准地名的使用、地名标志的设置和地名档案的管理等»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808171e9e181017201b0fe052e19
