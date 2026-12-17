import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《盘锦市人民代表大会及其常务委员会立法条例》 · 原文第 175 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818ff4159cb
常务委员会组成人员应当对地方性法规草案进行调查研究，准备审议意见。

行为要求。主体为常务委员会组成人员。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612818ff4159cb

def checkRule
    («主体为常务委员会组成人员» : Bool)
    («已确认适用» : Bool)
    («行为_对地方性法规草案进行调查研究，准备审议意见» : Option Bool) : Option Bool :=
  if «主体为常务委员会组成人员» && «已确认适用» then
    «行为_对地方性法规草案进行调查研究，准备审议意见»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612818ff4159cb
