import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《阳泉市滹沱河流域生态修复与保护条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185295e263b2962
在本市行政区域内滹沱河流域从事生产生活、开发建设、生态修复与保护、监督管理等有关活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181842c261c0185295e263b2962

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_滹沱河流域从事生产生活、开发建设、生态修复与保护、监督管理等有关活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_滹沱河流域从事生产生活、开发建设、生态修复与保护、监督管理等有关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181842c261c0185295e263b2962
