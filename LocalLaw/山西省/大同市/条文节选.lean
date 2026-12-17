import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《大同古城保护条例》 · 原文第 93 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768e51dc020f35
市人民政府应当按照保护对象分类建立大同古城保护名录，向社会公布，并对保护对象设置相应的保护标志牌。

行为要求。主体为市人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd401768e51dc020f35

def checkRule
    («主体为市人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_按照保护对象分类建立大同古城保护名录，向社会公布，并对保护对象设置相应的保护标志牌» : Option Bool) : Option Bool :=
  if «主体为市人民政府» && «已确认适用» then
    «行为_按照保护对象分类建立大同古城保护名录，向社会公布，并对保护对象设置相应的保护标志牌»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808175265dd401768e51dc020f35

/- 《大同市桑干河流域生态修复与保护条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188289a460d1ef4
本市行政区域内桑干河流域生态修复与保护以及监督管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818187c29b500188289a460d1ef4

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_桑干河流域生态修复与保护以及监督管理等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_桑干河流域生态修复与保护以及监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818187c29b500188289a460d1ef4

/- 《大同市长城保护条例》 · 原文第 36 行起
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d3aea997199
本市行政区域内长城的保护、管理、研究和利用，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181844232f701852d3aea997199

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_长城的保护、管理、研究和利用» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_长城的保护、管理、研究和利用»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181844232f701852d3aea997199
