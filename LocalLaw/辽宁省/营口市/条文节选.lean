import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《营口市机动车停车管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ddcab0cb77f19
本市行政区域内机动车停车设施的规划、建设、使用、管理和机动车停车管理适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016ddcab0cb77f19

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_机动车停车设施的规划、建设、使用、管理和机动车停车管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_机动车停车设施的规划、建设、使用、管理和机动车停车管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016ddcab0cb77f19

/- 《营口市生活垃圾分类管理条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd3f03790d9a
本市行政区域内生活垃圾源头减量、分类投放、分类收集、分类运输、分类处理和资源化利用及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818182f7fdc40182fd3f03790d9a

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_生活垃圾源头减量、分类投放、分类收集、分类运输、分类处理和资源化利用及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_生活垃圾源头减量、分类投放、分类收集、分类运输、分类处理和资源化利用及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818182f7fdc40182fd3f03790d9a
