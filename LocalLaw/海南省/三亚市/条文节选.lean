import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《三亚市三亚河保护管理规定》 · 原文第 80 行起
https://flk.npc.gov.cn/detail?id=ff8081817e3404aa017e43e984c21571
市水行政主管部门应当按照有关规定，将再生水利用纳入三亚河生态调水补水总体调配方案。

行为要求。主体为市水行政主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817e3404aa017e43e984c21571

def checkRule
    («主体为市水行政主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_按照有关规定，将再生水利用纳入三亚河生态调水补水总体调配方案» : Option Bool) : Option Bool :=
  if «主体为市水行政主管部门» && «已确认适用» then
    «行为_按照有关规定，将再生水利用纳入三亚河生态调水补水总体调配方案»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817e3404aa017e43e984c21571

/- 《三亚市山体保护条例》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff8081817e3404aa017e43ef73081581
在本市行政区域内开展的保护、管理、开发和利用山体及山体资源的活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e3404aa017e43ef73081581

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_开展的保护、管理、开发和利用山体及山体资源的活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_开展的保护、管理、开发和利用山体及山体资源的活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e3404aa017e43ef73081581
