import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《江西武功山风景名胜区——萍乡武功山景区条例》 · 原文第 248 行起
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fc5c2310651
本条例自2022年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.Vff8081817d4c44fc017d4fc5c2310651

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20220101)

theorem checks :
    checkRule 20211231 = false ∧
    checkRule 20220101 = true ∧
    checkRule 20220102 = true := by decide

end LocalLaw.Excerpts.Vff8081817d4c44fc017d4fc5c2310651

/- 《萍乡市城市公园和广场管理条例》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653f9423644b4
本市城市规划区内的城市公园、广场的管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181864a5e45018653f9423644b4

def checkRule
    («属于本市城市规划区内所指地域» : Bool)
    («属于所列对象或事项_城市公园、广场的管理活动» : Bool) : Bool :=
  «属于本市城市规划区内所指地域» && «属于所列对象或事项_城市公园、广场的管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181864a5e45018653f9423644b4
