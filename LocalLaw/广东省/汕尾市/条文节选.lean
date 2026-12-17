import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《汕尾市人才发展促进条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef1c6c9c7192
本市行政区域内的人才引进、流动、培养、开发、评价、使用、保障、激励和服务等工作，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818187c29b500187ef1c6c9c7192

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_人才引进、流动、培养、开发、评价、使用、保障、激励和服务等工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_人才引进、流动、培养、开发、评价、使用、保障、激励和服务等工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818187c29b500187ef1c6c9c7192

/- 《汕尾市农村建房条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533ce57bd7d55
本条例适用于本市行政区域内城镇开发边界外农村住宅的新建、改建、扩建、重建及其监督管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181844232f7018533ce57bd7d55

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_城镇开发边界外农村住宅的新建、改建、扩建、重建及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_城镇开发边界外农村住宅的新建、改建、扩建、重建及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181844232f7018533ce57bd7d55
