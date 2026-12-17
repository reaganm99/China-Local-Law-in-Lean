import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《云浮市优化营商环境条例》 · 原文第 67 行起
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186df5eea8d6f71
各级人民政府及其有关部门不得在招商引资过程中作出违背法律、法规、规章或者超出职权职能范围的政策承诺。

禁止。主体为各级人民政府及其有关部门。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181869cd6290186df5eea8d6f71

def checkRule
    («主体为各级人民政府及其有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_在招商引资过程中作出违背法律、法规、规章或者超出职权职能范围的政策承诺» : Option Bool) : Option Bool :=
  if «主体为各级人民政府及其有关部门» && «已确认适用» then
    «行为_在招商引资过程中作出违背法律、法规、规章或者超出职权职能范围的政策承诺».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181869cd6290186df5eea8d6f71

/- 《云浮市革命遗址保护条例》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff8081818895672101889896a21504cf
本条例适用于本市行政区域内革命遗址的调查、认定、保护、管理和利用等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081818895672101889896a21504cf

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_革命遗址的调查、认定、保护、管理和利用等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_革命遗址的调查、认定、保护、管理和利用等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081818895672101889896a21504cf
