import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《淄博市制定地方性法规条例》 · 原文第 248 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb61755c1e016178ac225d006c
参与表决前评估的人员应当具有一定的代表性、广泛性。

行为要求。主体为参与表决前评估的人员。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5bb61755c1e016178ac225d006c

def checkRule
    («主体为参与表决前评估的人员» : Bool)
    («已确认适用» : Bool)
    («行为_具有一定的代表性、广泛性» : Option Bool) : Option Bool :=
  if «主体为参与表决前评估的人员» && «已确认适用» then
    «行为_具有一定的代表性、广泛性»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5bb61755c1e016178ac225d006c

/- 《淄博市文明行为促进条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1058447154de
本市行政区域内的文明行为促进工作，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016e1058447154de

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_文明行为促进工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_文明行为促进工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016e1058447154de
