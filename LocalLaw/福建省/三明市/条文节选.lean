import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《三明市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8766a13530
统一规划、统一标准、统一监测、统一防治措施

闽江流域协同保护的四项措施。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff808181844232f701844f8766a13530

def checkRule
    («统一规划» : Bool)
    («统一标准» : Bool)
    («统一监测» : Bool)
    («统一防治措施» : Bool) : Bool :=
  «统一规划» && «统一标准» && «统一监测» && «统一防治措施»

theorem checks :
    checkRule true true true true = true ∧
    checkRule false true true true = false ∧
    checkRule true false true true = false ∧
    checkRule true true false true = false ∧
    checkRule true true true false = false := by decide

end LocalLaw.Excerpts.Vff808181844232f701844f8766a13530

/- 《三明市防汛避险人员转移规定》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b454d63099f
本市行政区域内防汛避险人员转移的相关活动，适用本规定。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181a1440bbc01a19b454d63099f

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_防汛避险人员转移的相关活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_防汛避险人员转移的相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181a1440bbc01a19b454d63099f
