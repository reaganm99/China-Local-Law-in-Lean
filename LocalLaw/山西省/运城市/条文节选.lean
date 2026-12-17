import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《运城市养犬管理规定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bfb51956e4
本市行政区域内犬只的饲养、免疫、登记、留检、领养、经营以及相关管理活动，适用本规定。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808081713927d1017180bfb51956e4

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_犬只的饲养、免疫、登记、留检、领养、经营以及相关管理活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_犬只的饲养、免疫、登记、留检、领养、经营以及相关管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808081713927d1017180bfb51956e4
