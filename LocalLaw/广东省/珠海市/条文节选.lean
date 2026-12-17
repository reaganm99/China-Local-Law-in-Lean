import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《珠海市供水用水管理条例》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178002f1dcd19cc
本条例适用于本市供水、用水及相关管理活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808177e75f880178002f1dcd19cc

def checkRule
    («属于本市所指地域» : Bool)
    («属于所列对象或事项_供水、用水及相关管理活动» : Bool) : Bool :=
  «属于本市所指地域» && «属于所列对象或事项_供水、用水及相关管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808177e75f880178002f1dcd19cc
