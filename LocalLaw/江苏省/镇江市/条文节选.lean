import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《镇江市人民代表大会常务委员会关于加强跨市域轨道交通运营和执法管理若干问题的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee70afa103bb
本市行政区域内跨市域运行的轨道交通，其列车车厢内部的运营安全、设施容貌、环境卫生、乘车秩序等管理，适用本决定。

车厢管理适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081819e48b44c019eee70afa103bb

def checkRule
    («在本市行政区域内» : Bool)
    («跨市域运行的轨道交通» : Bool)
    («属列举的车厢内部管理事项» : Bool) : Bool :=
  «在本市行政区域内» && «跨市域运行的轨道交通» && «属列举的车厢内部管理事项»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.Vff8081819e48b44c019eee70afa103bb
