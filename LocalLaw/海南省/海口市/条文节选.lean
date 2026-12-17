import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《海口市社会医疗机构管理办法》 · 原文第 48 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c59cb4cd9
本市行政区域内社会医疗机构的设置、执业及监督管理适用本办法。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161280c59cb4cd9

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_社会医疗机构的设置、执业及监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_社会医疗机构的设置、执业及监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161280c59cb4cd9
