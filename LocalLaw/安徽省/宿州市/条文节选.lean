import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《宿州市生活垃圾分类管理办法》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c78ed5b61066
本办法适用于本市城市化管理区域内生活垃圾分类投放、收集、运输、处理及其监督管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818185c455590185c78ed5b61066

def checkRule
    («属于本市城市化管理区域内所指地域» : Bool)
    («属于所列对象或事项_生活垃圾分类投放、收集、运输、处理及其监督管理等活动» : Bool) : Bool :=
  «属于本市城市化管理区域内所指地域» && «属于所列对象或事项_生活垃圾分类投放、收集、运输、处理及其监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818185c455590185c78ed5b61066
