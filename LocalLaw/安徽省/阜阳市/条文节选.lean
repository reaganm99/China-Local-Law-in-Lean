import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《阜阳市停车场建设与管理条例》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fa1f5bc3622
本条例适用于本市市区建成区停车场的规划、建设、使用与管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181844232f701844fa1f5bc3622

def checkRule
    («属于本市市区建成区所指地域» : Bool)
    («属于所列对象或事项_停车场的规划、建设、使用与管理等活动» : Bool) : Bool :=
  «属于本市市区建成区所指地域» && «属于所列对象或事项_停车场的规划、建设、使用与管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181844232f701844fa1f5bc3622
