import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《昌都市人民代表大会常务委员会讨论决定重大事项的规定》 · 原文第 77 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a6d4e0770831
报告机关应当按照市人大常委会审议意见研究处理的相关规定报告研究处理情况。

行为要求。主体为报告机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5bb688822730168a6d4e0770831

def checkRule
    («主体为报告机关» : Bool)
    («已确认适用» : Bool)
    («行为_按照市人大常委会审议意见研究处理的相关规定报告研究处理情况» : Option Bool) : Option Bool :=
  if «主体为报告机关» && «已确认适用» then
    «行为_按照市人大常委会审议意见研究处理的相关规定报告研究处理情况»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5bb688822730168a6d4e0770831
