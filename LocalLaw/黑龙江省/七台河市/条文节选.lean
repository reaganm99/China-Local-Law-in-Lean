import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《七台河市东北抗联文化遗存保护利用条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be3c3ee4a328e
本市行政区域内东北抗联文化遗存的调查、认定、保护和利用，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6a291f86016be3c3ee4a328e

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_东北抗联文化遗存的调查、认定、保护和利用» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_东北抗联文化遗存的调查、认定、保护和利用»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb6a291f86016be3c3ee4a328e
