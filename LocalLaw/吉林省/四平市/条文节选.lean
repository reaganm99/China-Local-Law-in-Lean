import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《四平市社会信用条例》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d0be895061ed
本条例适用于本市行政区域内社会信用信息管理、信用激励与惩戒、信用主体权益保障、信用环境建设等社会信用体系建设活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818180adcdb90180d0be895061ed

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_社会信用信息管理、信用激励与惩戒、信用主体权益保障、信用环境建设等社会信用体系建设活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_社会信用信息管理、信用激励与惩戒、信用主体权益保障、信用环境建设等社会信用体系建设活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818180adcdb90180d0be895061ed
