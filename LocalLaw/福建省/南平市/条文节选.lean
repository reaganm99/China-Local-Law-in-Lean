import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《南平市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e09fd3c448d
统一规划、统一标准、统一监测、统一防治措施

闽江流域协同保护的四项措施。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081818364da1401840e09fd3c448d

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

end LocalLaw.Excerpts.Vff8081818364da1401840e09fd3c448d
