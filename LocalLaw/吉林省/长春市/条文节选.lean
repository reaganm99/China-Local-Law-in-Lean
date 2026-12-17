import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《长春市农作物秸秆露天禁烧和综合利用管理条例》 · 原文第 76 行起
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600aed0563053
其他有关部门应当按照各自职责，做好秸秆露天禁烧和综合利用相关工作。

行为要求。主体为其他有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818185e7f939018600aed0563053

def checkRule
    («主体为其他有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_按照各自职责，做好秸秆露天禁烧和综合利用相关工作» : Option Bool) : Option Bool :=
  if «主体为其他有关部门» && «已确认适用» then
    «行为_按照各自职责，做好秸秆露天禁烧和综合利用相关工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818185e7f939018600aed0563053

/- 《长春市文明行为促进条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278b4b56674b6
本条例适用于本市行政区域内的文明行为促进工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808171e9e181017278b4b56674b6

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_文明行为促进工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_文明行为促进工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808171e9e181017278b4b56674b6

/- 《长春市物业管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b34d642610ce
本条例适用于本市行政区域内的物业管理活动及其监督管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818181a9352f0181b34d642610ce

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_物业管理活动及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_物业管理活动及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818181a9352f0181b34d642610ce
