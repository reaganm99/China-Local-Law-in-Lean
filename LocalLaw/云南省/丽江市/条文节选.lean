import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《丽江市人民代表大会常务委员会关于加强丽江市中心城区建筑风貌管控的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189050804fc38cf
坚持适用、经济、绿色、美观的建筑方针

中心城区建筑方针。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff80818188d322d50189050804fc38cf

def checkRule
    («适用» : Bool)
    («经济» : Bool)
    («绿色» : Bool)
    («美观» : Bool) : Bool :=
  «适用» && «经济» && «绿色» && «美观»

theorem checks :
    checkRule true true true true = true ∧
    checkRule false true true true = false ∧
    checkRule true false true true = false ∧
    checkRule true true false true = false ∧
    checkRule true true true false = false := by decide

end LocalLaw.Excerpts.Vff80818188d322d50189050804fc38cf
