import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《嘉兴市建筑垃圾管理条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff808181791b80770179633db80e2432
本市行政区域内建筑垃圾的产生、收集、运输、利用、处置等及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181791b80770179633db80e2432

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_建筑垃圾的产生、收集、运输、利用、处置等及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_建筑垃圾的产生、收集、运输、利用、处置等及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181791b80770179633db80e2432

/- 《嘉兴市户外广告和招牌设置条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c55ea4e80d37
本市行政区域内的户外广告和招牌的设置及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808171ba0ccc0171c55ea4e80d37

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_户外广告和招牌的设置及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_户外广告和招牌的设置及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808171ba0ccc0171c55ea4e80d37

/- 《嘉兴市生活垃圾分类管理条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff8081817d097430017d0ccb544504a7
本市行政区域内生活垃圾的源头减量和分类投放、收集、运输、处理及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817d097430017d0ccb544504a7

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_生活垃圾的源头减量和分类投放、收集、运输、处理及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_生活垃圾的源头减量和分类投放、收集、运输、处理及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817d097430017d0ccb544504a7
